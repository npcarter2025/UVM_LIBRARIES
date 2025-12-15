package CheckPointCallback;
use strict;
use XML::Simple qw(:strict);

use Data::Dumper;

sub echoInfo {
    my ( $this, $str ) = @_;
    print STDOUT $str;

}

###
# description :
#  return 1 : a new metric is found in the current score array
#             or a new score is added (higher numerator/changed denominator)
#  return 0 : no score added
# arguments :
#  @arg1 : ref of the last score array
#  @arg2 : ref of the current score array
###

sub getAddsValue {
    my ( $lastScoreArray, $currentScoreArray ) = @_;
    foreach my $currentScoreEntry ( @{$currentScoreArray} ) {
        my $found          = 0;
        my $currMetricName = $currentScoreEntry->{'metric'};
        my $currDenom      = $currentScoreEntry->{'denominator'};
        my $currNumer      = $currentScoreEntry->{'numerator'};
        foreach my $lastScoreEntry ( @{$lastScoreArray} ) {
            my $lastMetricName = $lastScoreEntry->{'metric'};
            if ( $lastMetricName eq $currMetricName ) {
                $found = 1;
                my $lastDenom = $lastScoreEntry->{'denominator'};
                my $lastNumer = $lastScoreEntry->{'numerator'};

                # return 1, if either numberator goes up or denominator
                # changes
                # Note that denominator can change if new
                # covergroups are added or flexible merging causes
                # denominator to come down.
                if (   ( $currNumer > $lastNumer )
                    || ( $currDenom != $lastDenom ) )
                {
                    return 1;
                }
            }
        }

        # This directory contains a metric which last directory did not.
        if ( $found == 0 ) {
            return 1;
        }
    }

    # no score added
    return 0;
}

sub process {
    my ($this) = @_;

    # Parsing checkpoint log XML file
    # Extract the current score and coverage database path
    my $xml
        = XML::Simple->new( ForceArray => 1, KeepRoot => 1, KeyAttr => [] );
    my $data = $xml->XMLin( $this->{FileName} );

    if ( !$data ) {
        die('config-eror');
    }

    my $topTag     = $data->{'checkpointed_databases'};
    my $baseScore  = $topTag->[0]->{'basescore'};
    my $scoreArray = $baseScore->[0]->{'score'};

    # Print out the current coverage scores
    $this->echoInfo("BaseScore-->\n");
    foreach my $scoreEntry ( @{$scoreArray} ) {
        $this->echoInfo(
            "\t$scoreEntry->{'metric'} : $scoreEntry->{'numerator'} / $scoreEntry->{'denominator'}\n"
        );
    }
    $this->echoInfo("\n");

    my $dirArray       = $topTag->[0]->{'dir'};
    my $lastScoreArray = $scoreArray;
    foreach my $directory ( @{$dirArray} ) {
        my $newModel     = 0;
        my $canDeleteDir = 1;
        if ( 'yes' eq $directory->{'newmodel'} ) {
            $canDeleteDir = 0;
            $newModel     = 1;
        }
        my $stringToEcho
            = "$directory->{'path'} :  error = $directory->{'error'}";
        if ($newModel) {
            $stringToEcho .= ' : newmodel = yes';
        }
        $stringToEcho .= "-->\n";
        $this->echoInfo($stringToEcho);
        my $testArray = $directory->{'test'};
        if ( 'yes' eq $directory->{'error'} ) {
            $canDeleteDir = 0;
        }

     # if a directory was submitted with newmodel=1 flag, you can't delete it.
        foreach my $test ( @{$testArray} ) {
            my $scoreArray = $test->{'score'};
            my $addValue   = &getAddsValue( $lastScoreArray, $scoreArray );
            my $status     = 'candelete';
            if ($addValue) {
                $status       = 'addsvalue';
                $canDeleteDir = 0;
            }
            if ($newModel) {
                $status       = 'newmodel';
                $canDeleteDir = 0;
            }
            $this->echoInfo("\t$test->{'name'} : status = $status\n");
            foreach my $scoreEntry ( @{$scoreArray} ) {
                $this->echoInfo(
                    "\t\t$scoreEntry->{'metric'} : $scoreEntry->{'numerator'} / $scoreEntry->{'denominator'}\n"
                );
            }
            $lastScoreArray = $scoreArray;
        }
        if ( $this->{DeleteUselessDirs} ) {
            if ($canDeleteDir) {
                system("rm -rf $directory->{'path'}");
            }
        }
    }
}

sub new {
    my ( $this, %parm ) = @_;
    my $class = ref($this) || $this;
    my $data = {};
    $data->{FileName}          = $parm{'FileName'};
    $data->{DeleteUselessDirs} = $parm{'DeleteUselessDirs'};
    bless $data, $class;
    return $data;
}

sub execute {
    my ($this) = @_;
    $this->process();
}

1;
