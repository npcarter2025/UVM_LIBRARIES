package VtgWebServer;
use strict;
use base qw(HTTP::Server::Simple::CGI);
use HTTP::Server::Simple;
use VtgUtils;
use VtgConstants;
use Data::Dumper;
use DBI;

sub new {
    my ( $this, %parm ) = @_;
    my $class = ref($this) || $this;
    my $port = 8080;
    if ( $parm{'port'} ) {
        $port = $parm{'port'};
    }
    my $data = HTTP::Server::Simple::CGI->new($port);
    $data->{DbsToProcess}     = [];
    $data->{Stopped}          = 0;
    $data->{NumClientsToWait} = 0;
    $data->{SwitchCgDbs}      = [];
    if ( $parm{'Owners'} ) {
        $data->{Owners} = $parm{'Owners'};
    }

    bless $data, $class;
    ##TODO:create if it does not exist.
    ##TODO: change autocommit to 0.
    $data->{DbFlow} = 1;
    if ( $data->{DbFlow} ) {
        my $dataDir  = $parm{datadir};
        my $fileName = 'location.db';
        my $fn       = $dataDir . '/' . $fileName;
        if ( !( -e $fn ) ) {
            my $cmdLineTool
                = 'sqlite3.cmd';    #$ENV{VCS_HOME} . '/bin/sqlite3.cmd';
            my $command = qq[ $cmdLineTool ];
            $command .= qq[ $fn ];
            $command
                .= qq[  'CREATE TABLE dirNameTable (location text, status int); CREATE INDEX dirNameTableIndex  on dirNameTable (location, status);'  ];

            #warn "$command\n";
            system($command);
        }
        my $test_dsn      = 'dbi:SQLite:dbname=' . $fn;
        my $test_user     = '';
        my $test_password = '';
        $data->{Dbh} = DBI->connect( $test_dsn, $test_user, $test_password,
            { RaiseError => 1, AutoCommit => 1 } );
        if ( !$data->{Dbh} ) {
            return undef;
        }
        $data->createSqlStatements();
    }

    return $data;
}

sub createSqlStatements {
    my ($this) = @_;
    my $dbh    = $this->{Dbh};
    my $table  = 'dirNameTable';

    #print "successfully opened db: $dbh\n";
    my $insertDir = $dbh->prepare(
        qq{
	    INSERT INTO $table (location, status) VALUES (?, ?);
	  }
    );
    if ( !$insertDir ) {
        warn "Error preparing insert sql code.\n";
        die('now');
    }
    $this->{InsertDir} = $insertDir;

    #SELECT * FROM $table WHERE status=? LIMIT ?;
    my $selectUnprocessedDirs = $dbh->prepare(
        qq{
	    SELECT * FROM $table  LIMIT ?;
	  }
    );

    if ( !$selectUnprocessedDirs ) {
        warn "Error preparing select sql code.\n";
        die('now');
    }

    $this->{SelectDirs} = $selectUnprocessedDirs;

    my $deleteDir = $dbh->prepare(
        qq{
		DELETE FROM $table WHERE location=?;
	}
    );
    if ( !$deleteDir ) {
        warn "Error preparing deleting sql code.\n";
        die('now');
    }
    $this->{DeleteDir} = $deleteDir;

    my $setDirStatus = $dbh->prepare(
        qq{
		UPDATE $table set status=? WHERE location=?;
	  }
    );

    if ( !$setDirStatus ) {
        warn "Error preparing setDirStatus sql code.\n";
        die('now');
    }
    $this->{SetDirStatus} = $setDirStatus;

    #SELECT COUNT(*) from  $table WHERE status=?;
    my $countDirStatus = $dbh->prepare(
        qq{
		SELECT COUNT(*) from  $table ;
	  }
    );

    if ( !$countDirStatus ) {
        warn "Error preparing countDirStatus sql code.\n";
        die('now');
    }

    $this->{CountDirStatus} = $countDirStatus;

}

sub printHeader {
    my ( $this, $cgi ) = @_;
    print "HTTP/1.0 200 OK\r\n";
    print "Content-Type: xml";
    print "\r\n\r\n";

    #print $cgi->header(-status=>'200 OK');

}

sub insertSimulationDbDir {
    my ( $this, $name, $switchcg ) = @_;
    if ( $this->{DbFlow} ) {
        my $status = VtgConstants::DEFAULT_MERGE;
        if ($switchcg) {
            $status |= VtgConstants::RESET_HIT_COUNT_AMD_SWITHCG;
        }
        $this->{InsertDir}->execute( $name, $status ) || die('failed insert');
        $this->{InsertDir}->finish() || die('failed insert finish');

     #warn "INSERT unproc dirs left = ", $this->getNumUnProcessedDirs(), "\n";
    }
    else {
        if ($switchcg) {
            $this->populateSwitchDbs($name);
        }
        push( @{ $this->{DbsToProcess} }, $name );
    }
}

sub populateSwitchDbs {
    my ( $this, $location ) = @_;
    my $numDaemons = scalar( @{ $this->{Owners} } );
    for ( my $index = 0; $index < $numDaemons; ++$index ) {
        push(
            @{ $this->{SwitchCgDbs} },
            { Location => $location, Owner => $this->{Owners}->[$index] }
        );
    }

}

sub fetchSwitchDbDirIfAny {
    my ( $this, $num, $arrayRef, $owner ) = @_;
    my $numSwitchDbDirs = scalar( @{ $this->{SwitchCgDbs} } );
    if ($numSwitchDbDirs) {
        my $index = 0;
        foreach my $entry ( @{ $this->{SwitchCgDbs} } ) {
            if ( $entry->{Owner} eq $owner ) {
                push(
                    @{$arrayRef},
                    {   Location => $entry->{Location},
                        Flag     => VtgConstants::RESET_HIT_COUNT_AMD_SWITHCG
                    }
                );
                splice( @{ $this->{SwitchCgDbs} }, $index, 1 );
                return 1;
            }
            ++$index;
        }
    }
    return 0;
}

sub fetchSimulationDirs {
    my ( $this, $num, $arrayRef, $owner ) = @_;
    my $hasSwitchDbDirs
        = $this->fetchSwitchDbDirIfAny( $num, $arrayRef, $owner );
    if ($hasSwitchDbDirs) {
        return;
    }
    if ( $this->{DbFlow} ) {
        $this->{SelectDirs}->execute($num) || die('failed SelectDirs');
        my ( $location, $status );
        $this->{SelectDirs}->bind_columns( \$location, \$status );
        while ( $this->{SelectDirs}->fetch() ) {
            ##switch coverage model. populate the array of SwitchDbsToProcess.
            ##Remove this db from sqlite store.
            if ( ( $status & (VtgConstants::RESET_HIT_COUNT_AMD_SWITHCG) ) ) {
                my $numEle = scalar( @{$arrayRef} );
                splice( @{$arrayRef}, 0, $numEle );
                $this->populateSwitchDbs($location);
                $this->{SelectDirs}->finish();
                my $newStatus = (VtgConstants::DEFAULT_MERGE)
                    | (VtgConstants::SUBMIITED_AS_NEW_MODEL_DIR);
                $this->{SetDirStatus}->execute( $newStatus, $location )
                    || die('failed SetDirStatus');
                $this->{SetDirStatus}->finish()
                    || die('failed SetDirStatus finish');
                return;
            }
            push( @{$arrayRef}, { Location => $location, Flag => $status } );
        }
        $this->{SelectDirs}->finish();
        foreach my $entry ( @{$arrayRef} ) {
            ##simply delete them or what????:TODO: decide.
            $this->{DeleteDir}->execute( $entry->{Location} )
                || die('failed DeleteDir');
            ##TODO: Change magic number 1 to const.
            ##$this->{SetDirStatus}->execute(1, $loc);

        }
        $this->{DeleteDir}->finish() || die('failed DeleteDir finish');

      #warn "FETCH unproc dirs left = ", $this->getNumUnProcessedDirs(), "\n";
      #$this->{SetDirStatus}->finish();
    }
    else {
        my $index = 0;
        while (( $index < $num )
            && ( scalar( @{ $this->{DbsToProcess} } ) ) )
        {
            my $dbloc = shift( @{ $this->{DbsToProcess} } );
            push( @{$arrayRef}, { Location => $dbloc, Flag => 0 } );
            ++($index);
        }
    }
}

sub removeProcessedDirs {
    my ( $this, $arrayRef ) = @_;
    foreach my $loc ( @{$arrayRef} ) {
        ##TODO: Change magic number 1 to const.
        $this->{DeleteDir}->execute($loc);
    }
    $this->{DeleteDir}->finish();
}

sub getNumUnProcessedDirs {
    my ($this) = @_;
    my $numSwitchDbDirs = scalar( @{ $this->{SwitchCgDbs} } );
    if ( $this->{DbFlow} ) {
        $this->{CountDirStatus}->execute() || die('failed CountDir ');
        my $num_cols = 0;
        $this->{CountDirStatus}->bind_columns( \$num_cols );
        $this->{CountDirStatus}->fetch();
        $this->{CountDirStatus}->finish();
        return ( $num_cols + $numSwitchDbDirs );
    }
    else {
        return ( scalar( @{ $this->{DbsToProcess} } ) + $numSwitchDbDirs );
    }

}

sub exitWebServer {
    my ($this) = @_;
    if ( $this->{Dbh} ) {
        undef $this->{CountDirStatus};
        undef $this->{SetDirStatus};
        undef $this->{DeleteDir};
        undef $this->{InsertDir};
        undef $this->{SelectDirs};
    }
    exit(0);
}

sub handle_request {
    my ( $this, $cgi ) = @_;

    #print Dumper($cgi);
    my $type = $cgi->param('type');
    if ($type) {
        if ( $type eq 'sim' ) {
            if ( $this->{Stopped} ) {
                return undef;
            }
            my $switchcg = 0;
            my $dbloc    = $cgi->param('dbloc');
            $switchcg = $cgi->param('switchcg');
            $this->insertSimulationDbDir( $dbloc, $switchcg );
            $this->printHeader($cgi);
            print qq[<dbsummary currdb="$dbloc" />];
        }
        elsif ( $type eq 'urgd' ) {
            if ( $this->{Stopped} ) {
                my $numUnProcessed = $this->getNumUnProcessedDirs();
                if ( 0 == $numUnProcessed ) {
                    print qq[<exitnow/>\n];
                    $this->{NumClientsToWait} = $this->{NumClientsToWait} - 1;
                    if ( 0 == $this->{NumClientsToWait} ) {
                        $this->exitWebServer();
                    }
                    return;
                }
            }
            my $num = $cgi->param('num');
            if ( !$num ) {
                $num = 1;
            }
            my $owner = $cgi->param('owner');
            my @dblocarray;
            $this->fetchSimulationDirs( $num, \@dblocarray, $owner );
            $this->printHeader($cgi);
            my $response = &VtgUtils::createDbListXml( \@dblocarray );
            print $response;
        }
        elsif ( $type eq 'done' ) {
            my $processedDbs = $cgi->param('processeddbs');
            $this->printHeader($cgi);
            print qq [<good /> \n];
        }
        elsif ( $type eq 'stop' ) {
            $this->{Stopped} = 1;
            my $numclients = $cgi->param('numclients');
            $this->{NumClientsToWait} = $numclients;
            $this->printHeader($cgi);
            print qq[<stop>Initiating stop sequence.</stop>];
            if ( 0 == $this->{NumClientsToWait} ) {
                $this->exitWebServer();
            }
        }
        elsif ( $type eq 'echo' ) {
            $this->printHeader($cgi);
            print qq [<alive pid="$$"/> \n];
        }
        elsif ( $type eq 'count' ) {
            $this->printHeader($cgi);
            my $numUnProcessed = $this->getNumUnProcessedDirs();
            print qq [<alive num="$numUnProcessed"/> \n];
        }
        else {
            print STDERR "Unknown type::Why are you generating wrong urls\n";
        }
    }
    else {
        print STDERR "Missing type::Why are you generating wrong urls\n";
    }
}

sub print_banner {

}

sub run {
    my ($this) = @_;
    eval { &HTTP::Server::Simple::run($this); };
    if ($@) {
        print STDERR "$@", "\n";
        print STDERR "Check if some other process is running on ",
            $this->{port}, "\n";
    }
}

1;
