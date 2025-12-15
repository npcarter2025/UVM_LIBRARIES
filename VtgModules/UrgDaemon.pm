#!/usr/bin/perl -w
use strict;

package UrgDaemon;
use VtgMergeClientIntf;
use IO::Socket::INET;
use FileHandle;
use VtgUtils;
use VtgConstants;
use Time::HiRes qw(gettimeofday);
use File::Copy::Recursive qw(dircopy pathrmdir);
autoflush STDOUT 1;
autoflush STDERR 1;
use constant {
    MERGE_CMD      => 0,
    EXIT_CMD       => 1,
    CHECKPOINT_CMD => 2
};

##call it only from new
sub killUrg1IfItExists {
    my ($this) = @_;
    my $regExp
        = '.*urg1.*server_mode.*port.*' . $this->{MergeDaemonPort} . '.*';
    my @regExpArray = ($regExp);
    &VtgUtils::killProcs( \@regExpArray );
}

sub new {
    my ( $this, %parm ) = @_;
    my $class = ref($this) || $this;
    my $data = {};
    my $mergeDaemonPort;
    if ( $parm{'MergeDaemonPort'} ) {
        $mergeDaemonPort = $parm{'MergeDaemonPort'};
    }
    $data->{MergeDaemonPort} = $mergeDaemonPort;

    my $mergeDaemonAddr;
    if ( $parm{'MergeDaemonAddr'} ) {
        $mergeDaemonAddr = $parm{'MergeDaemonAddr'};
    }
    $data->{MergeDaemonAddr} = $mergeDaemonAddr;

    my $webServAddr;
    if ( $parm{'WebServAddr'} ) {
        $webServAddr = $parm{'WebServAddr'};
    }
    $data->{WebServAddr} = $webServAddr;

    my $webServPort;
    if ( $parm{'WebServPort'} ) {
        $webServPort = $parm{'WebServPort'};
    }
    $data->{WebServPort} = $webServPort;

    my $checkPointCallBack;
    if ( $parm{'CheckPointCallBack'} ) {
        $checkPointCallBack = $parm{'CheckPointCallBack'};
    }
    $data->{CheckPointCallBack} = $checkPointCallBack;

    my $preCallBack;
    if ( $parm{'PreCallBack'} ) {
        $preCallBack = $parm{'PreCallBack'};
    }
    $data->{PreCallBack} = $preCallBack;

    my $postCallBack;
    if ( $parm{'PostCallBack'} ) {
        $postCallBack = $parm{'PostCallBack'};
    }
    $data->{PostCallBack} = $postCallBack;

    my $timeGranularity;
    if ( $parm{'TimeGranularity'} ) {
        $timeGranularity = $parm{'TimeGranularity'};
    }
    $data->{TimeGranularity} = $timeGranularity;

    my $directoryPrefix;
    if ( $parm{'DirectoryPrefix'} ) {
        $directoryPrefix = $parm{'DirectoryPrefix'};
    }

    $data->{DirectoryPrefix} = $directoryPrefix;

    my $name;
    if ( $parm{'Name'} ) {
        $name = $parm{'Name'};
    }
    $data->{Name} = $name;

    my $baseDir = $directoryPrefix . "/" . $data->{Name};
    system("mkdir -p $baseDir");

    $data->{UserDir} = $baseDir . '/UserDir';
    system("mkdir -p $data->{UserDir}");

##logs for success and fail commands.
    my $internalDir = $baseDir . "/InternalDir";
    my $logDir      = $internalDir . "/logs";
    system("mkdir -p $logDir");

    $data->{LogDir} = $logDir;
    my $commandLog = "$logDir/commands.log";
    my $failCmdLog = "$data->{UserDir}/err.log";
    $data->{CmdLogFH} = undef;

    my $loggingEnabled = 0;
    if ( $parm{'LoggingEnabled'} ) {
        $loggingEnabled = $parm{'LoggingEnabled'};
    }

    if ($loggingEnabled) {
        $data->{CmdLogFH} = FileHandle->new();
        $data->{CmdLogFH}->open(">$commandLog")
            || die("Error opening log: $commandLog");
    }
    $data->{FailCmdFH} = FileHandle->new();
    $data->{FailCmdFH}->open(">$failCmdLog")
        || die("Error opening log: $failCmdLog");

    $data->{CheckPointIndex} = 0;

    $data->{CheckPointDir}       = $internalDir . "/CheckPoint";
    $data->{CheckPointName}      = $data->{CheckPointDir} . "/test";
    $data->{CheckPointDirActual} = $data->{CheckPointDir} . ".vdb"
        ; ##ideally this should be same as CheckPointDir. Its different due to a bug in ucapi.

    my $restartAfterNumDbs = 300;
    if ( $parm{'RestartAfterNumDbs'} ) {
        $restartAfterNumDbs = $parm{'RestartAfterNumDbs'};
    }

    $data->{RestartAfterNumDbs} = $restartAfterNumDbs;

    my $numDbsToFetchAtATime = 10;
    if ( $parm{'NumDbsToFetchAtATime'} ) {
        $numDbsToFetchAtATime = $parm{'NumDbsToFetchAtATime'};
    }

    $data->{'NumDbsToFetchAtATime'} = $numDbsToFetchAtATime;

    #socket used for communication with merge daemon.
    $data->{MergeDaemonSocket} = undef;

    $data->{WebServInf} = VtgMergeClientIntf->new(
        server => $data->{WebServAddr},
        port   => $data->{WebServPort},
        owner  => $mergeDaemonPort
    );

    $data->{UncheckPointedDbs} = [];

    bless $data, $class;
    $data->killUrg1IfItExists();
    return $data;
}

sub connectToUrg {
    my ($this) = @_;
    $this->{MergeDaemonSocket} = IO::Socket::INET->new(
        PeerPort  => $this->{MergeDaemonPort},
        Proto     => 'tcp',
        PeerAddr  => $this->{MergeDaemonAddr},
        ReuseAddr => 1
    );
    return $this->{MergeDaemonSocket};
}

##Caller ensures that all daemon's are uniquely named.
##This is what each deamon does.
##Create a directory with <daemon's name>. Look for the pid file. If there is no urg1 process running with this pid and this daemon's name, restart it.

sub startUrg {
    my ($this) = @_;
    my $pid = fork();
    if ( 0 == $pid ) {
        my $port   = $this->{MergeDaemonPort};
        my $cmd    = 'urg -server_mode port ' . $port . ' &';
        my $status = exec($cmd );
    }
    ##wait for urg to run and block.
    ##TODO, put logic to try a fixed number of times before dying.
    my $numAttempts = 0;
    my $sock        = $this->connectToUrg();
    my $succStarted = 0;
    while ( !$sock || !$sock->connected() ) {
        sleep(2);
        $sock = $this->connectToUrg();
        if ( $sock && $sock->connected() ) {
            $succStarted = 1;
            last;
        }
        $numAttempts += 1;
        if ( $numAttempts == 30 ) {
            last;
        }
    }
    if ( 0 == $succStarted ) {
        ##This never returns;
        $this->cleanUp();
        return undef;
    }
    if ( -e $this->{UserDir} ) {
        my @dirArray;
        my $dirName = $this->{UserDir} . '/MergedDb';
        if ( -e $dirName ) {
            ##use different flag for this. this should not come in callback.
            push(
                @dirArray,
                {   Location => $dirName,
                    Flags    => VtgConstants::CHECK_POINT_DIR
                }
            );

        #send initial request to load database if checkpoint directory exists.
            $this->sendCommand( MERGE_CMD, 1, \@dirArray );
        }
    }
    return $sock;
}

#TODO: error check for webserver not running.
sub getWebServIntf {
    my ($this) = @_;
    return $this->{WebServInf};
}

sub readLineFromSocket {
    my ( $this, $mySocket ) = ( $_[0], $_[1] );
    my $tmpChar = '';
    my $text    = "";
    do {
        $text = $text . $tmpChar;
        my $retVal = $mySocket->read( $tmpChar, 1 );
        if ( !$retVal ) {

            #	return undef;
            die "socket disconnected";
        }
    } while ( ( $tmpChar ne "\r" ) && ( $tmpChar ne "\n" ) );

    $mySocket->read( $tmpChar, 1 );
    return $text;
}

sub writeLineToSocket {
    my ( $this, $mySocket, $value ) = @_;
    if ( !$mySocket->connected() ) {
        die "socket disconnected";
    }
    print $mySocket $value;
}

sub logErrorMessage {
    my ( $this, $message ) = @_;
    my $fh = $this->{FailCmdFH};
    print $fh "$message \n";
}

sub sendMergeRequest {
    my ( $this, $mySocket, $dirArrayRef ) = @_;
    my $numDirs = scalar( @{$dirArrayRef} );
    my $retCode;
    $this->writeLineToSocket( $mySocket, "cmd:merge\r\n" );
    $this->writeLineToSocket( $mySocket, "$numDirs\r\n" );
    foreach my $dir ( @{$dirArrayRef} ) {
        $this->writeLineToSocket( $mySocket, "$dir->{Location}\r\n" );
        ##TODO: fix it.
        $this->writeLineToSocket( $mySocket, "$dir->{Flags}\r\n" );
    }
    $this->writeLineToSocket( $mySocket, "cmd:done\r\n" );
    $retCode = $this->readLineFromSocket($mySocket);
    while ( $retCode ne "result:done" ) {
        $this->logErrorMessage($retCode);
        if ( $retCode eq "result:none" ) {
            return $retCode;
        }
        $retCode = $this->readLineFromSocket($mySocket);
    }
    return $retCode;
}

sub writeMergeRequest {
    my ( $this, $fh, $dirArrayRef ) = @_;
    my $numDirs = scalar( @{$dirArrayRef} );
    print $fh "cmd:merge\r\n";
    print $fh "$numDirs\r\n";
    foreach my $dir ( @{$dirArrayRef} ) {
        print $fh "$dir->{Location}\r\n";
        ##TODO: fix it.
        print $fh "$dir->{Flags}\r\n";
    }
    print $fh "cmd:done\r\n";
}

sub sendCheckPointRequest {
    my ( $this, $mySocket, $checkPointName, $checkPointLog ) = @_;
    print $mySocket "cmd:checkpoint\r\n";
    print $mySocket "$checkPointName\r\n";
    print $mySocket "$checkPointLog\r\n";
    print $mySocket "cmd:done\r\n";
    my $retCode = $this->readLineFromSocket($mySocket);
    while ( $retCode ne "result:done" ) {
        $this->logErrorMessage($retCode);
        if ( $retCode eq "result:none" ) {
            return $retCode;
        }
        $retCode = $this->readLineFromSocket($mySocket);
    }
    if ( $retCode eq "result:done" ) {
        $this->copyMergedDbToUserDir();
    }
    return $retCode;
}

sub writeCheckPointRequest {
    my ( $this, $fh, $checkPointName, $checkPointLog ) = @_;
    print $fh "cmd:checkpoint\r\n";
    print $fh "$checkPointName\r\n";
    print $fh "$checkPointLog\r\n";
    print $fh "cmd:done\r\n";
}

sub sendExitRequest {
    my ( $this, $mySocket ) = @_;
    print $mySocket "cmd:exit\r\n";
    print $mySocket "cmd:done\r\n";
    my $retCode = $this->readLineFromSocket($mySocket);
    while ( $retCode ne "result:done" ) {
        $this->logErrorMessage($retCode);
        if ( $retCode ne "result:none" ) {
            return $retCode;
        }
        $retCode = $this->readLineFromSocket($mySocket);
    }
    return $retCode;
}

sub writeExitRequest {
    my ( $this, $fh ) = @_;
    print $fh "cmd:exit\r\n";
    print $fh "cmd:done\r\n";
}

sub writeCommand {
    my ( $this, $fh, $cmdType, @otherArgs ) = @_;
    if ( $cmdType == MERGE_CMD ) {
        $this->writeMergeRequest( $fh, @otherArgs );
    }
    elsif ( $cmdType == EXIT_CMD ) {
        $this->writeExitRequest($fh);
    }
    elsif ( $cmdType == CHECKPOINT_CMD ) {
        $this->writeCheckPointRequest( $fh, @otherArgs );
    }
    else {
        print $fh "unknown command\r\n";
    }

}

sub getLastCheckPointLog {
    my ($this) = @_;
    if ( $this->{CheckPointCallBack} ) {
        my $index        = $this->{CheckPointIndex} - 1;
        my $logDir       = $this->{LogDir};
        my $chkPointFile = "$logDir/chkpoint_" . $index . '.log';
        return $chkPointFile;
    }
    return "nolog";
}

sub getNextCheckPointLog {
    my ($this) = @_;
    if ( $this->{CheckPointCallBack} ) {
        my $index        = $this->{CheckPointIndex};
        my $logDir       = $this->{LogDir};
        my $chkPointFile = "$logDir/chkpoint_" . $index . '.log';
        $this->{CheckPointIndex} = $this->{CheckPointIndex} + 1;
        return $chkPointFile;
    }
    return "nolog";
}

sub flushUncheckPointedDbs {
    my ($this) = @_;
    if ( $this->{CheckPointCallBack} ) {
        my $chkPointFileArgs = $this->getLastCheckPointLog();
        my $pid              = fork();
        if ( $pid == 0 ) {
            my $command = $this->{CheckPointCallBack} . "  $chkPointFileArgs";

            #warn $command , "\n";
            if ( -e $chkPointFileArgs ) {
                if ( -s $chkPointFileArgs ) {
                    exec($command);
                }
            }
            exit(0);
        }
    }
    $this->{UncheckPointedDbs} = [];

}

sub logCommand {
    my ( $this, $cmdType, @otherArgs ) = @_;
    if ( $this->{CmdLogFH} ) {
        $this->writeCommand( $this->{CmdLogFH}, $cmdType, @otherArgs );
    }
}

sub sendCommand {
    my ( $this, $cmdType, $numTries, @otherArgs ) = @_;
    eval {
        my $mySocket = $this->{MergeDaemonSocket};
        if ( $cmdType == MERGE_CMD ) {
            $this->sendMergeRequest( $mySocket, @otherArgs );
        }
        elsif ( $cmdType == EXIT_CMD ) {
            $this->sendExitRequest($mySocket);
        }
        elsif ( $cmdType == CHECKPOINT_CMD ) {
            $this->sendCheckPointRequest( $mySocket, @otherArgs );
        }
        else {
            print STDERR "unknown command\n";
        }
    };
    if ($@) {

        #exception thrown.
        if ( $@ =~ /disconnected/ ) {
            ##urg died :(. ##TODO: save log of failed databases.
            ##print "urg died :(\n";
            #must restart urg.
            $this->startUrg();
            if ($numTries) {
                $this->sendCommand( $cmdType, $numTries - 1, @otherArgs );
            }
            else {
                ##If a command fails , write all the uncheckpoints dbs  to faillog.
                ##Note that you are writing all the uncheckpoints dbs and not other args.
                if ( $cmdType == MERGE_CMD ) {
                    $this->writeCommand( $this->{FailCmdFH}, MERGE_CMD,
                        $this->{UncheckPointedDbs} );
                }
                else {
                    $this->writeCommand( $this->{FailCmdFH}, $cmdType,
                        @otherArgs );
                }

                $this->flushUncheckPointedDbs();
                ##Write failed command to log. If its a MERGE_CMD, it has already been written to the fail log.
            }
        }
    }
    else {
        if ( $cmdType == CHECKPOINT_CMD ) {
            ##If a checkpoint command succeeds, flush the list of dbs in memory.
            $this->flushUncheckPointedDbs();
        }

    }
    ##write command to log if logging is enabled.
    $this->logCommand( $cmdType, @otherArgs );
}

##TOD0: catch SIGINTR and checkpoint before exiting.
sub checkPointAndRestart {
    my ( $this, $mysocket ) = @_;
    ##TODO: what to do if check point failed :((
    #TODO#retry/not-retry??? check-point if it fails.
    ##TODO: what to do if exit failed :((
    $this->sendCommand( CHECKPOINT_CMD, 0,
        $this->{CheckPointName},
        $this->getNextCheckPointLog()
    );
    $this->sendCommand( EXIT_CMD, 0 );
    sleep(2);
    $this->{MergeDaemonSocket} = undef;
    my $retVal = $this->startUrg();
    if ( !$retVal->connected() ) {
        warn "wrong sock\n";
    }
    return $retVal;

}

sub preCall {
    my ($this) = @_;
    if ( $this->{PreCallBack} ) {
        my $command = $this->{PreCallBack};

        #system($command);
        my $pid = fork();
        if ( 0 == $pid ) {
            exec($command);
        }
    }
}

sub postCall {
    my ($this) = @_;
    if ( $this->{PostCallBack} ) {
        my $command = $this->{PostCallBack};

        #system($command);
        my $pid = fork();
        if ( 0 == $pid ) {
            exec($command);
        }
    }
}

sub run {
    my ($this) = @_;
    $this->preCall();
    my $mysocket = $this->startUrg();
    $mysocket = $this->{MergeDaemonSocket};
    my $webServIntf          = $this->getWebServIntf();
    my $numMerged            = 0;
    my $numWaitBeforeRestart = $this->{RestartAfterNumDbs};
    my $numToFetch           = $this->{NumDbsToFetchAtATime};
    my $numSoFar             = 0;
    $this->{LastTime} = gettimeofday();

    while (1) {
        my $currTime = gettimeofday();
        if ( $numMerged >= $numWaitBeforeRestart
            || (( $currTime - $this->{LastTime} ) > $this->{TimeGranularity} )
            )
        {
            #warn "RESTARRRRRRRRRRRRRRTING $numMerged, $numSoFar\n";
            $this->checkPointAndRestart($mysocket);
            $mysocket = $this->{MergeDaemonSocket};
            if ( !$mysocket->connected() ) {
                warn "thisis bad sock:((\n";
            }
            $numMerged = 0;
            $this->{LastTime} = gettimeofday();
        }
        my $exitNow = 0;
        my @locations;
        my $numlocs = 0;
        eval {
            @locations
                = $webServIntf->fetchDbLocations( $numToFetch, \$exitNow );
        };
        if ($@) {

            #exception thrown.
            if ( $@ =~ /disconnected/ ) {
            }
        }
        else {
            if ($exitNow) {
                $this->cleanUp();
            }
            $numlocs = scalar(@locations);
        }
        if ($numlocs) {
            push( @{ $this->{UncheckPointedDbs} }, @locations );
            $mysocket = $this->{MergeDaemonSocket};
            if ( !$mysocket->connected() ) {
                warn "unconnected sock $mysocket:(( \n";
            }
            $this->sendCommand( MERGE_CMD, 1, \@locations );
            $numMerged += $numlocs;
            $numSoFar  += $numlocs;
        }
        else {
            ##nothing generated yet. sleep for 5 sec before pinging again.
            #warn "$numSoFar\n";
            sleep(2);
        }
    }
}

sub copyMergedDbToUserDir {
    my ($this) = @_;
    if ( -e $this->{CheckPointDirActual} ) {
        my $name       = $this->{UserDir} . '/MergedDb';
        my $backupName = $this->{UserDir} . '/backupDb';
        if ( -e $name ) {
            pathrmdir($backupName);
            rename $name, $backupName;
        }
        my $dirToCopy = $this->{CheckPointDirActual};

        local $File::Copy::Recursive::RMTrgDir = 2;
        my $ret = dircopy( $dirToCopy, $name );

        ### in case this copy is not successful becuase of disc full,
        ### we can copy back backup
        if ( defined $ret ) {
            #### this copy is successful, delete backup
            pathrmdir($backupName);
        }
        elsif ( -e $backupName ) {
            #### not successful. recover from the backup.
            print STDERR "Cannot copy $dirToCopy to $name: $! \n";
            pathrmdir($name);
            rename $backupName, $name;
        }
    }
}

sub cleanUp {
    my ($this) = @_;
    my $mysocket = $this->{MergeDaemonSocket};
    if ( $mysocket && $mysocket->connected() ) {
        $this->sendCommand( CHECKPOINT_CMD, 0,
            $this->{CheckPointName},
            $this->getNextCheckPointLog()
        );
        $this->sendCommand( EXIT_CMD, 0 );
    }
    $this->copyMergedDbToUserDir();

    if ( $this->{CmdLogFH} ) {
        close( $this->{CmdLogFH} );
    }
    if ( $this->{FailCmdFH} ) {
        close( $this->{FailCmdFH} );
    }
    $this->postCall();
    exit(0);
}

1;

