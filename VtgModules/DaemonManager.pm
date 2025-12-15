package DaemonManager;
use strict;
use UrgDaemon;
use VtgWebServer;
use VtgGenIntf;
use VtgForkFunc;
use Data::Dumper;
use Fcntl qw(:flock);

sub getPidFileName {
    my ($this) = @_;
    my $hostName = `hostname`;
    $hostName =~ s/\n//g;
    my $retVal = $this->{DataDir} . '/' . $hostName . '_pidfile';
    return $retVal;
}

sub getPidBackupFileName {
    my ($this) = @_;
    my $retVal = $this->getPidFileName() . '.bak';
    return $retVal;
}

sub getLockSemaphoreFile {
    my ($this) = @_;
    my $hostName = `hostname`;
    $hostName =~ s/\n//g;
    my $retVal = $this->{DataDir} . '/.' . $hostName . '_lock.sem';
    return $retVal;
}

# Function to lock (waits indefinitely)
# It's to get locked during reading data and writing them into the pidfile,
# in case it's overwritten by restart jobs.
# Another purpose is to get the next restart job waiting until the current
# job launching is finished.
sub getLock {
    my ($this) = @_;
    my $semaphore_file = $this->getLockSemaphoreFile();
    open( SEM, ">$semaphore_file" ) || die "Cannot create semaphore: $!";
    flock( SEM, LOCK_EX ) || die "Lock failed: $!";
}

#Function to unlock
sub releaseLock {
    close(SEM);
}

sub new {
    my ( $this, $params ) = @_;
    my $class = ref($this) || $this;
    my $data = {};

    $data->{LservPort}             = $params->{'LservPort'};
    $data->{NumDaemons}            = $params->{'NumDaemons'};
    $data->{DataDir}               = $params->{'DataDir'};
    $data->{CheckPointCallBack}    = $params->{CheckPointCallBack};
    $data->{PreCallBack}           = $params->{PreCallBack};
    $data->{PostCallBack}          = $params->{PostCallBack};
    $data->{CheckpointGranularity} = $params->{CheckpointGranularity};
    $data->{TimeGranularity}       = $params->{TimeGranularity};
    $data->{PreloadMergedDb}       = $params->{PreloadMergedDb};
    $data->{DirectoryPrefix}       = $params->{DirectoryPrefix};
    $data->{ServPostStartCallBack} = $params->{ServPostStartCallBack};
    $data->{LoggingEnabled}        = $params->{LoggingEnabled};
    $data->{DaemonPortStart}       = $params->{DaemonPortStart};
    $data->{RetryCount}            = $params->{RetryCount};
    $data->{AllProcs}->{pidfile}->[0]->{process} = [];

    system("mkdir -p $data->{DirectoryPrefix}");
    bless $data, $class;
    return $data;
}

sub launchLserv {
    my ($this)  = @_;
    my $port    = $this->{LservPort};
    my $datadir = $this->{DataDir};
    my $pid     = fork();
    if ( 0 == $pid ) {
        my $command = 'perl -S VtgWebServerInst.pl ';
        $command .= " --port=$port ";
        $command .= " --datadir=$datadir ";
        my $initPort   = $this->{DaemonPortStart};
        my $i          = 0;
        my $numDaemons = $this->{NumDaemons};
        for ( $i = 0; $i < $numDaemons; $i = $i + 1 ) {
            my $mergeDaemonPort = $initPort + $i;
            $command .= " --daemon=$mergeDaemonPort ";
        }

        #warn $command, "\n";
        exec($command);
    }
    push(
        @{ $this->{AllProcs}->{pidfile}->[0]->{process} },
        {   pid  => $pid,
            name => 'VtgWebServerInst.pl',
            port => $port,
            key  => ["port=$port"]
        }
    );
    print STDERR "Waiting for location server [$pid] to launch..";

    my $getIntf = VtgGenIntf->new( server => 'localhost',
        port => $this->{LservPort} );
    my $numToTry = $this->{RetryCount} || 10;

    #warn "retry = $numToTry";

    my $index               = 0;
    my $successFullLaunched = 0;
    while (1) {
        my $pidReturned;
        eval { $pidReturned = $getIntf->dispatchCheckAliveRequest(); };
        if ($@) {
            ++$index;
            if ( $index >= $numToTry ) {
                $successFullLaunched = 0;
                print STDERR "Unable to launch Location server [$pid] \n";
                last;
            }

            print STDERR "..";
            sleep(2);
        }
        else {
            if ( $pidReturned == $pid ) {
                $successFullLaunched = 1;
                print STDERR
                    "\nLocation server [$pid] successfully launched\n";
            }
            else {
                print STDERR
                    "Unable to launch Location server [$pid] : some other instance started it [$pidReturned] successfully.\n";
            }
            last;
        }
    }
    if ( !$successFullLaunched ) {
        exit(0);
    }
    if ( $this->{ServPostStartCallBack} ) {
        my $postStartId = fork();
        if ( 0 == $postStartId ) {
            my $command = $this->{ServPostStartCallBack};
            exec($command);
        }
    }
}

sub launchMergeDaemon {
    my ( $this, $mergeDaemonPort ) = @_;
    my $webServAddr           = 'localhost';
    my $webServPort           = $this->{LservPort};
    my $name                  = "UrgDaemon_" . $mergeDaemonPort;
    my $checkPointCallBack    = $this->{CheckPointCallBack};
    my $preCallBack           = $this->{PreCallBack};
    my $postCallBack          = $this->{PostCallBack};
    my $checkpointGranularity = $this->{CheckpointGranularity};
    my $timeGranularity       = $this->{TimeGranularity};
    my $directoryPrefix       = $this->{DirectoryPrefix};
    my $loggingEnabled        = $this->{LoggingEnabled};
    my $pid                   = fork();
    if ( 0 == $pid ) {
        my $command = 'perl -S UrgDaemonInst.pl ';
        $command .= " --webServAddr=$webServAddr ";
        $command .= " --webServPort=$webServPort ";
        $command .= " --mergeDaemonPort=$mergeDaemonPort ";
        $command .= " --name=$name ";
        $command .= " --checkPointCallBack='$checkPointCallBack' ";
        $command .= " --preCallBack='$preCallBack' ";
        $command .= " --postCallBack='$postCallBack' ";
        $command .= " --checkpointGranularity=$checkpointGranularity ";
        $command .= " --directoryPrefix=$directoryPrefix ";
        $command .= " --timeGranularity=$timeGranularity ";
        $command .= " --loggingEnabled=$loggingEnabled ";

        #warn $command, "\n";
        exec($command);
    }
    push(
        @{ $this->{AllProcs}->{pidfile}->[0]->{process} },
        {   pid  => $pid,
            name => 'UrgDaemonInst.pl',
            port => $mergeDaemonPort,
            key  => [
                "webServAddr=$webServAddr",
                "webServPort=$webServPort",
                "mergeDaemonPort=$mergeDaemonPort",
                "name=$name"
            ]
        }
    );
}

sub getRegExp {
    my ( $this, $process ) = @_;

}

sub readPidFileAndStartSelective {
    my ($this) = @_;
    my $getIntf = VtgGenIntf->new( server => 'localhost',
        port => $this->{LservPort} );
    my $xml
        = XML::Simple->new( ForceArray => 1, KeepRoot => 1, KeyAttr => [] );
    my $fileName = $this->getPidFileName();
    my $data     = $xml->XMLin($fileName);

    if ( $data->{pidfile}->[0]->{process} ) {
        my $processArray = $data->{pidfile}->[0]->{process};
        foreach my $process ( @{$processArray} ) {
            my $name      = $process->{name};
            my $pid       = $process->{pid};
            my $port      = $process->{port};
            my $keysArray = $process->{key};
            my $regExp    = '.*' . $pid . '.*' . $name . '.*';
            foreach my $key ( @{$keysArray} ) {
                $regExp .= $key . '.*';
            }
            my $procExists = &VtgUtils::procExists($regExp);
            if ($procExists) {
                my $procResponding = 1;
                my $pidReturned;
                if ( $name =~ /VtgWebServerInst.pl/i ) {

                    if ( $port != $this->{LservPort} ) {
                        print STDERR
                            "Found a WebServer running on the different port [$port] instead of [$this->{LservPort}] which is specified in the config file.\n";
                        exit(0);
                    }

                    ##must check if it is alive.
                    eval {
                        $pidReturned = $getIntf->dispatchCheckAliveRequest();
                    };
                    if ($@) {
                        warn "VtgWebServer not responding [$process->{pid}]";
                        kill 9, $pid;
                        $procResponding = 0;
                    }
                    else {
                        if ( $pidReturned != $pid ) {
                            print STDERR
                                "Found a different WebServer running on the same port [$pidReturned] instead of [$pid].\n";
                            exit(0);
                        }
                    }
                }
                if ($procResponding) {
                    push(
                        @{ $this->{AllProcs}->{pidfile}->[0]->{process} },
                        $process
                    );
                    warn "process already exists [$process->{pid}] \n";
                    next;
                }
            }
            {
                if ( $name =~ /VtgWebServerInst.pl/i ) {
                    $this->launchLserv();
                }
                elsif ( $name =~ /UrgDaemonInst.pl/i ) {
                    my $mergeDaemonPort = $process->{port};
                    if ($mergeDaemonPort) {
                        $this->launchMergeDaemon($mergeDaemonPort);
                    }
                    else {
                        die 'corrupted pid file';
                    }
                }
                else {
                    die 'corrupted pid file';
                }
            }
        }
        $this->dumpPidFile();
    }
    else {
        die "corrupted pid file $fileName ";
    }
}

sub dumpPidFile {
    my ($this) = @_;
    my $xml
        = XML::Simple->new( ForceArray => 1, KeepRoot => 1, KeyAttr => [] );

    #print Dumper($this->{AllProcs});
    my $content  = $xml->XMLout( $this->{AllProcs} );
    my $fh       = FileHandle->new();
    my $fileName = $this->getPidFileName();
    $fh->open(">$fileName") || die("Error opening log: $fileName");
    print $fh $content;
    my $pidBackupFile = $this->getPidBackupFileName();
    unlink($pidBackupFile);
    system("cp -rf $fileName  $pidBackupFile ");
}

sub startFromScratch {
    my ($this) = @_;
    $this->launchLserv();
    my $initPort   = $this->{DaemonPortStart};
    my $i          = 0;
    my $numDaemons = $this->{NumDaemons};
    for ( $i = 0; $i < $numDaemons; $i = $i + 1 ) {
        my $mergeDaemonPort = $initPort + $i;
        $this->launchMergeDaemon($mergeDaemonPort);
    }

    $this->dumpPidFile();
}

sub killAllPocs {
    my ( $this, $fileName ) = @_;
    my $xml
        = XML::Simple->new( ForceArray => 1, KeepRoot => 1, KeyAttr => [] );
    my $data = $xml->XMLin($fileName);
    if ( $data->{pidfile}->[0]->{process} ) {
        my $processArray = $data->{pidfile}->[0]->{process};
        foreach my $process ( @{$processArray} ) {
            my $name      = $process->{name};
            my $pid       = $process->{pid};
            my $keysArray = $process->{key};
            my $regExp    = '.*' . $pid . '.*' . $name . '.*';
            foreach my $key ( @{$keysArray} ) {
                $regExp .= $key . '.*';
            }
            my $procExists = &VtgUtils::procExists($regExp);
            if ($procExists) {
                push(
                    @{ $this->{AllProcs}->{pidfile}->[0]->{process} },
                    $process
                );
                kill 9, $pid;
                warn "process already exists $pid\n";
                next;
            }
        }
        $this->dumpPidFile();
    }
    else {
        die 'corrupted pid file';
    }
}

sub start {
    my ($this) = @_;
    my $fileName = $this->getPidFileName();
    $this->getLock();
    if ( -e $fileName ) {
        $this->readPidFileAndStartSelective();
    }
    else {
        $this->startFromScratch();
    }
    $this->releaseLock();
}

sub sendStopRequest {
    my ( $this, $numClients ) = @_;
    my $getIntf = VtgGenIntf->new( server => 'localhost',
        port => $this->{LservPort} );
    eval { $getIntf->dispatchStopRequest($numClients); };
    if ($@) {
        ##TODO: retry.
        warn "server died already\n";
    }
}

sub stopMergeServ {
    my ($this) = @_;
    my $xml
        = XML::Simple->new( ForceArray => 1, KeepRoot => 1, KeyAttr => [] );
    my $fileName   = $this->getPidFileName();
    my $data       = $xml->XMLin($fileName);
    my $numClients = 0;
##count the number of active merge daemons.
    if ( $data->{pidfile}->[0]->{process} ) {
        my $processArray = $data->{pidfile}->[0]->{process};
        foreach my $process ( @{$processArray} ) {
            my $name      = $process->{name};
            my $pid       = $process->{pid};
            my $port      = $process->{port};
            my $keysArray = $process->{key};
            my $regExp    = '.*' . $pid . '.*' . $name . '.*';
            foreach my $key ( @{$keysArray} ) {
                $regExp .= $key . '.*';
            }
            my $procExists = &VtgUtils::procExists($regExp);
            if ($procExists) {
                push(
                    @{ $this->{AllProcs}->{pidfile}->[0]->{process} },
                    $process
                );
                if ( $name =~ /VtgWebServerInst.pl/i ) {
                    ## in case user stops server in a wrong port so that server can not successsfully be stoped,
                    ## even the result is that there is no way to stop the running it. we need check the port number.
                    if ( $port != $this->{LservPort} ) {
                        print STDERR
                            "You are trying to stop the merge server through a wrong port[$this->{LservPort}] specified in the config file. the port is [$port] obtained from the pid file in running the merge server.\n";
                        print STDERR
                            "Please specify the right config file to stop the merge server.\n";
                        exit(0);
                    }
                }
                if ( $name =~ /UrgDaemonInst.pl/i ) {
                    $numClients += 1;
                }
                next;
            }
            else {
                if ( $name =~ /VtgWebServerInst.pl/i ) {
                    ##must for stopping.
                    $this->launchLserv();
                }
            }
        }
    }
    else {
        die 'corrupted pid file';
    }
    $this->sendStopRequest($numClients);
    unlink($fileName);
}

sub stop {
    my ($this) = @_;
    my $fileName = $this->getPidFileName();
    if ( -e $fileName ) {
        $this->stopMergeServ();
    }
    else {
        warn
            "Couldn't find pid file. You are probably trying to stop the merge server multiple times. Stopping the merge server initiates the stop sequence which terminates when all the submitted coverage databases have been merged.\n";
    }
    my $lockFile = $this->getLockSemaphoreFile();
    if ( -e $lockFile ) {
        unlink($lockFile);
    }
}

sub forceStop {
    my ($this) = @_;
    my $fileName = $this->getPidFileName();
    if ( -e $fileName ) {
        $this->killAllPocs($fileName);
        unlink($fileName);
    }
    else {
        warn "couldn't find pid file. Trying the pid backup file.\n";
        $fileName = $this->getPidBackupFileName();
        if ( -e $fileName ) {
            $this->killAllPocs($fileName);
        }
        else {
            warn "Even the backup pid file does not exist.\n";
        }
    }
    my $lockFile = $this->getLockSemaphoreFile();
    if ( -e $lockFile ) {
        unlink($lockFile);
    }
}

=begin1
sub launchLserv {
	my($this, $port) = @_;
	print STDERR "$port\n";
	my $server = VtgWebServer->new(port=>$port);
	$server->run();
}
=end
=cut

=begin1
sub launchMergeDaemon {
	my($this,  $webServAddr, $webServPort, $mergeDaemonPort, $name, $checkPointCallBack, $preCallBack, $postCallBack, $checkpointGranularity) = @_;
	my $urgDaemon = UrgDaemon->new(
		MergeDaemonPort=>$mergeDaemonPort,
		MergeDaemonAddr=>'localhost',
		WebServAddr=>$webServAddr,
		WebServPort=>$webServPort,
		Name=>$name,
		RestartAfterNumDbs=>$checkpointGranularity,
		NumDbsToFetchAtATime=>'5',
		CheckPointCallBack=>'/depot/qsc/VG1.0/bin/cat',
		PreCallBack=> $preCallBack,
		PostCallBack=> $postCallBack,
		BaseDir=>$name
	);
	my @sigsToHandle = ('INT', 'HUP', 'QUIT');
	foreach my $sig (@sigsToHandle) {
		$SIG{$sig} = sub {$urgDaemon->cleanUp();};
	}
	$urgDaemon->run();
	print STDERR "cleanup your stuff\n";
	$urgDaemon->cleanUp();
}
=end
=cut

=begin 1
sub run {
	my($this) = @_;
	$this->{forkObj}->createChild(\&launchLserv, $this, $this->{LservPort});
	print STDERR "Waiting for location server to launch....\n";
	sleep(5);
	##TODO: Put logic to find unused ports.
	my $initPort = 12345;
	my $i = 0;
	my $numDaemons = $this->{NumDaemons};
	for($i = 0; $i<$numDaemons; $i=$i+1) {
		my $webServAddr = 'localhost';
		my $webServPort = $this->{LservPort};
		my $mergeDaemonPort = $initPort + $i; 
		my $name = "UrgDaemon_" . $mergeDaemonPort;
		$this->{forkObj}->createChild(\&launchMergeDaemon, $this,  $webServAddr, $webServPort, $mergeDaemonPort, $name, $this->{CheckPointCallBack}, $this->{PreCallBack}, $this->{PostCallBack}, $this->{CheckpointGranularity}) ;
	}
	while(1) {
		sleep(10);
	}
}
=end
=cut

1;
