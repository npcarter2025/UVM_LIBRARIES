#!/usr/bin/perl -w
package VtgMergeClientIntf;
use strict;
use LWP::UserAgent;
use XML::Simple;
use Data::Dumper;

sub new {
    my ( $this, %parm ) = @_;
    my $class  = ref($this) || $this;
    my $owner  = undef;
    my $port   = 8080;
    my $server = 'localhost';
    if ( $parm{'port'} ) {
        $port = $parm{'port'};
    }
    if ( $parm{'server'} ) {
        $server = $parm{'server'};
    }
    if ( $parm{'owner'} ) {
        $owner = $parm{'owner'};
    }
    my $data;
    $data->{Port}   = $port;
    $data->{Server} = $server;
    $data->{Owner}  = $owner;
    bless $data, $class;
    return $data;
}

sub sendProcessedDbs {
    my ( $this, $processeddbs ) = @_;
    my $ua = LWP::UserAgent->new;
    $ua->timeout(60);

    my $url      = 'http://' . $this->{Server} . ':' . $this->{Port};
    my $response = $ua->post(
        $url,
        [   'type'         => 'done',
            'processeddbs' => $processeddbs
        ]
    );

    if ( $response->is_success ) {
        my $content = $response->content;
        warn "$content\n";
    }
    else {
        #error callback later.
        #print STDERR "Error dispatching db location to the server. ";
        die "socket disconnected";
    }
}

sub fetchDbLocations {
    my ( $this, $numDbs, $exitNowRef ) = @_;
    my $ua = LWP::UserAgent->new;
    $$exitNowRef = 0;
    $ua->timeout(60);

    my $url
        = 'http://'
        . $this->{Server} . ':'
        . $this->{Port}
        . '/?type=urgd&num='
        . $numDbs
        . '&owner='
        . $this->{Owner};
    my $response = $ua->get($url);

    if ( $response->is_success ) {
        my $content = $response->content;
        return VtgUtils::parseAndCreateDbList( $content, $exitNowRef );
    }
    else {
        #error callback later.
        #print STDERR "Error dispatching db location to the server. ";
        die "socket disconnected";
    }

}

1;
