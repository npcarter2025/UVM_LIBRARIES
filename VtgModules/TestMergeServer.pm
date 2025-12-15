BEGIN {
    my $vcs1TopDir = `vcs -location -full64`;
    $vcs1TopDir =~ s/\n//g;

    #print  "$vcs1TopDir";
    if ( !( -e "$vcs1TopDir/lib/SQLite.so" ) ) {
        $vcs1TopDir = `vcs -location`;
        $vcs1TopDir =~ s/\n//g;
    }
    my $newPath = $ENV{PATH} . ':' . $vcs1TopDir . '/bin';
    $ENV{PATH} = $newPath;
    my $dirToInclude1 = $ENV{VCS_HOME} . "/etc/ExternalModules";
    push( @INC, $dirToInclude1 );
    push( @INC, '.' );
    my $dirToInclude2 = $ENV{VCS_HOME} . "/etc/VtgModules";
    push( @INC, $dirToInclude2 );
    my $oldPerl5Lib = $ENV{PERL5LIB};
    my $newPerl5Lib = "$dirToInclude1:$dirToInclude2";

    if ($oldPerl5Lib) {
        $newPerl5Lib = $newPerl5Lib . ":$oldPerl5Lib";
    }
    $ENV{PERL5LIB} = $newPerl5Lib;
    ##now set LD_LIBRARY_PATH
    my $oldLdLibPath = $ENV{LD_LIBRARY_PATH};
    my $newLdLibPath = $vcs1TopDir . '/lib:' . $oldLdLibPath;
    $ENV{LD_LIBRARY_PATH} = $newLdLibPath;

    #print "$ENV{PATH}\n";
    #print "$ENV{PERL5LIB}\n";
    #print "@INC\n";
    #print "$ENV{LD_LIBRARY_PATH}\n";
}

package TestMergeServer;
use strict;
use VtgSimClientIntf;
use Cwd;
use Getopt::Long;

sub new {
    my ( $this, %parm ) = @_;
    my $class = ref($this) || $this;
    my $data = {};
    $data->{ConfigFile}       = $parm{'ConfigFile'};
    $data->{ValidDataBase}    = $parm{'ValidDataBase'};
    $data->{CorruptDataBase}  = $parm{'CorruptDataBase'};
    $data->{NewModelDataBase} = $parm{'NewModelDataBase'};
    $data->{TempDir}          = $parm{'TempDir'};
    $data->{Port}             = $parm{'Port'};
    $data->{NumToSend}        = $parm{'NumToSend'};
    $data->{CatReps}          = $parm{'CatReps'};
    $data->{ValidSent}        = 0;
    $data->{CorruptSent}      = 0;
    $data->{Server}           = $parm{'Server'} || 'localhost';
    $data->{NumDaemons}       = $parm{'NumDaemons'} || 1;
    $data->{NewModel}         = $parm{'NewModel'};

    bless $data, $class;
    return $data;
}

sub initializeSystem {
    my ($this) = @_;
    my $command
        = "perl -S mergeserv.pl --config=" . $this->{ConfigFile} . " --start";
    $this->{ValidSent}   = 0;
    $this->{CorruptSent} = 0;
    system($command);
}

sub infiniteSend {
    my ( $this, $numToSend, $timeToSleep ) = @_;
    my $simcli = VtgSimClientIntf->new(
        server => $this->{Server},
        port   => $this->{Port}
    );
    srand(0);
    my $iter = 0;
    while (1) {
        my $numValidSent   = 0;
        my $numCorruptSent = 0;
        my $tempDir        = $this->{TempDir} . "_" . $iter;
        system("rm -rf $tempDir");
        system("mkdir -p $tempDir");
        for ( my $i = 0; $i < $numToSend; ++$i ) {
            my $val = rand(1);
            my $dbToSend;
            if ( $val >= 0.5 ) {
                $dbToSend = $this->{ValidDataBase};
                ++$numValidSent;
            }
            else {
                if ( !$this->{CorruptDataBase} ) {
                    next;
                }
                $dbToSend = $this->{CorruptDataBase};
                ++$numCorruptSent;
            }
            system("ln -s $dbToSend $tempDir/db_$i");
            my $str = getcwd() . "/" . "$tempDir/db_$i";

            #print "$str\n";
            my $retVal = $simcli->dispatchDbLocation($str);
            if ($retVal) {
                print "$retVal\n";
            }
            else {
                warn "Either server stopped or not running\n";
            }
        }
        $this->{ValidSent}   += $numValidSent;
        $this->{CorruptSent} += $numCorruptSent;
        print "So far, valid = ", $this->{ValidSent}, "corrupt = ",
            $this->{CorruptSent}, "\n";
        print "sleeping now...\n";
        sleep($timeToSleep);
        print "waking up again...\n";
        ++$iter;
    }

}

sub infiniteStream {
    my ($this) = @_;
    $this->infiniteSend( 1000, 900 );
}

sub sendRandomDataBases {
    my ( $this, $tempDir ) = @_;
    my $simcli = VtgSimClientIntf->new(
        server   => $this->{Server},
        port     => $this->{Port},
        newmodel => $this->{NewModel}
    );
    srand(0);
    my $numValidSent   = 0;
    my $numCorruptSent = 0;
    my $numValids      = scalar( @{ $this->{ValidDataBase} } );
    my $numCorrupts    = scalar( @{ $this->{CorruptDataBase} } );
    my $validIndex     = 0;
    my $corruptIndex   = 0;

    for ( my $i = 0; $i < $this->{NumToSend}; ++$i ) {
        my $dbToSend;
        if ( !$numCorrupts ) {
            $dbToSend = $this->{ValidDataBase}->[$validIndex];
            ++$numValidSent;
            $validIndex = ( $validIndex + 1 ) % $numValids;
        }
        else {
            ##If corrupt databases are present switch to random mode.
            my $val = rand(1);
            if ( $val >= 0.5 ) {
                $dbToSend = $this->{ValidDataBase}->[$validIndex];
                ++$numValidSent;
                $validIndex = ( $validIndex + 1 ) % $numValids;
            }
            else {
                $dbToSend = $this->{CorruptDataBase}->[$corruptIndex];
                ++$numCorruptSent;
                $corruptIndex = ( $corruptIndex + 1 ) % $numCorrupts;
            }
        }

        #warn "$dbToSend\n";
        system("ln -s $dbToSend $tempDir/db_$i");
        my $str = "./" . "$tempDir/db_$i";

        #print "$str\n";
        my $retVal = $simcli->dispatchDbLocation($str);
        if ($retVal) {
            print "$retVal\n";
        }
        else {
            warn "Either server stopped or not running\n";
        }
    }
    $this->{ValidSent}   += $numValidSent;
    $this->{CorruptSent} += $numCorruptSent;
}

sub shutdownSystem {
    my ($this) = @_;
    my $command
        = "perl -S mergeserv.pl --config=" . $this->{ConfigFile} . " --stop";
    system($command);
}

sub countNumLines {
    my ($elog) = @_;
    my $lines = 0;
    my $buffer;
    open( FILE, $elog ) or die "Can't open `$elog': $!";
    while ( sysread FILE, $buffer, 4096 ) {
        $lines += ( $buffer =~ tr/\n// );
    }
    close FILE;
    return $lines;
}

sub sendNewModel {
    my ( $this, $tempDir ) = @_;
    my $numNew = scalar( @{ $this->{NewModelDataBase} } );
    for ( my $i = 0; $i < $numNew; ++$i ) {
        my $dbToSend = $this->{NewModelDataBase}->[$i];
        my $simcli   = VtgSimClientIntf->new(
            server   => $this->{Server},
            port     => $this->{Port},
            newmodel => 1
        );
        system("ln -s $dbToSend $tempDir/db_$i");
        my $str    = "./" . "$tempDir/db_$i";
        my $retVal = $simcli->dispatchDbLocation($str);
        if ($retVal) {
            print "$retVal\n";
        }
        else {
            warn "Either server stopped or not running\n";
        }
    }
}

sub test1 {
    my ($this) = @_;
    system("rm -rf $this->{TempDir}");
    system("mkdir -p $this->{TempDir}");
    $this->initializeSystem();
    my $tempDir = $this->{TempDir};
    $this->sendRandomDataBases($tempDir);
    my $tempDirNew = $this->{TempDir} . '_new';
    system("rm -rf $tempDirNew");
    system("mkdir -p $tempDirNew");
    $this->sendNewModel($tempDirNew);
    $this->shutdownSystem();
    my $done = 0;

    while ( !$done ) {
        sleep(5);
        if ( -e 'done.file' ) {
            my $numLines = &countNumLines('done.file');
            if ( $numLines == $this->{NumDaemons} ) {
                last;
            }
        }
    }
    system('rm done.file');

    my $errorLog = `find . -name err.log`;
    $errorLog =~ tr/\n/ /;
    my @errLogs = split( / /, $errorLog );
    my $numErrors = 0;
    @errLogs = sort { $a cmp $b } @errLogs;
    print "@errLogs";
    foreach my $elog (@errLogs) {
        my $buffer;
        my $lines = 0;
        open( FILE, $elog ) or die "Can't open `$elog': $!";
        while ( sysread FILE, $buffer, 4096 ) {
            $lines += ( $buffer =~ tr/\n// );
        }
        close FILE;
        $numErrors += $lines;
    }

    print "	$numErrors  : $this->{CorruptSent}\n";    #VCSMSG_EXCLUDE
    if ( $numErrors != $this->{CorruptSent} ) {
        print "TEST FAILED\n";
    }
    else {
        print "FIRST TEST PASSED: Do report generation.\n";
        my $savedDb  = `find . -name MergedDb`;
        my $savedDbs = `find . -name MergedDb`;
        $savedDbs =~ tr/\n/ /;
        my @savedDatabases = split( / /, $savedDbs );
        my $command = "urg  -format text -report myrep";
        foreach my $sdb (@savedDatabases) {
            $command .= "  -dir $sdb ";
        }

        system($command);

        #warn ($command);
        if ( $this->{CatReps} ) {
            if ( -e "myrep/grpinfo.txt" ) {
                system("cat myrep/grpinfo.txt");
            }
            if ( -e "myrep/assertcategories.txt" ) {
                system("cat myrep/assertcategories.txt");
            }
            elsif ( -e "myrep/asserts.txt" ) {
                system("cat myrep/asserts.txt");
            }
        }
    }
}

1;
