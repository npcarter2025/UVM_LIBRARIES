#!/usr/bin/perl -w
package VtgUtils;

sub killProcs {
    my ($regExpArray) = @_;
    my $userName = `whoami`;
    open( PS, "ps -fw --cols=8192 U  $userName|" ) or die "Cannot open ps \n";
    my $val;
    while ( $val = <PS> ) {
        my @fields = split( /\s+/, $val );
        foreach my $regExp ( @{$regExpArray} ) {
            if ( $val =~ /$regExp/ ) {

                #print $val, "\n";
                warn "killing $val\n";
                kill 9, $fields[1];
                last;
            }
        }
    }
    close(PS);
}

sub procExists {
    my ($regExp) = @_;
    my $userName = `whoami`;
    open( PS, "ps -fw --cols=8192 U  $userName|" ) or die "Cannot open ps \n";
    my $val;
    my $retVal = 0;
    while ( $val = <PS> ) {
        my @fields = split( /\s+/, $val );
        if ( $val =~ /$regExp/ ) {
            $retVal = 1;
            last;
        }
    }
    close(PS);
    return $retVal;
}

sub parseAndCreateDbList {
    my ( $content, $exitNowRef ) = @_;
    my $xml
        = XML::Simple->new( ForceArray => 1, KeepRoot => 1, KeyAttr => [] );
    my $data = $xml->XMLin($content);

    #print Dumper($data);
    my $dbArray = undef;
    if ( $data->{'exitnow'} ) {
        $$exitNowRef = 1;
        return undef;
    }
    my $results = $data->{'urgd'};
    if ( $results->[0]->{'db'} ) {
        $dbArray = $results->[0]->{'db'};
    }
    my @retValArray;
    foreach my $entry ( @{$dbArray} ) {
        push( @retValArray,
            { Location => $entry->{'content'}, Flags => $entry->{'flags'} } );
    }
    return @retValArray;
}

sub createDbListXml {
    my ($dblocarrayRef) = @_;
    my $retVal;
    my $numActual = scalar( @{$dblocarrayRef} );
    $retVal .= qq[<urgd numdbs="$numActual">\n];
    foreach my $entry ( @{$dblocarrayRef} ) {
        my $flag  = $entry->{Flag};
        my $dbloc = $entry->{Location};
        $retVal .= qq[<db flags="$flag">$dbloc</db>\n];

        #warn "return  $entry->{Location}  $entry->{Flag}\n";
    }
    $retVal .= qq[</urgd>];
    return $retVal;
}

1;
