#!/usr/bin/perl -w
use strict;
use LWP::UserAgent;

package VtgGenIntf;

sub new {
    my ( $this, %parm ) = @_;
    my $class  = ref($this) || $this;
    my $port   = 8080;
    my $server = 'localhost';
    if ( $parm{'port'} ) {
        $port = $parm{'port'};
    }
    if ( $parm{'server'} ) {
        $server = $parm{'server'};
    }
    my $data;
    $data->{Port}   = $port;
    $data->{Server} = $server;
    bless $data, $class;
    return $data;
}

sub dispatchCheckAliveRequest {
    my ($this) = @_;

    my $ua = LWP::UserAgent->new;
    $ua->timeout(60);

    my $url
        = 'http://' . $this->{Server} . ':' . $this->{Port} . '/?type=echo';
    my $response = $ua->get($url);

    if ( $response->is_success ) {
        my $content = $response->content;
        $content =~ s/\D//g;
        if ( !$content ) {
            die "garbled response for check alive request.";
        }
        return $content;

        #do nothing later.
    }
    else {
        die "socket disconnected";
    }
}

sub dispatchStopRequest {
    my ( $this, $numClients ) = @_;

    my $ua = LWP::UserAgent->new;
    $ua->timeout(60);

    my $url
        = 'http://'
        . $this->{Server} . ':'
        . $this->{Port}
        . '/?type=stop&numclients='
        . $numClients;
    my $response = $ua->get($url);

    if ( $response->is_success ) {
        return $response->content;

        #do nothing later.
    }
    else {
        die "socket disconnected";
    }
}

1;
