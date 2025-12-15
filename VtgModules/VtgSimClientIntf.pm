#!/usr/bin/perl -w
use strict;
use LWP::UserAgent;

package VtgSimClientIntf;
use URI::Escape;

sub new {
    my ( $this, %parm ) = @_;
    my $class    = ref($this) || $this;
    my $port     = 8080;
    my $server   = 'localhost';
    my $newmodel = 0;
    if ( $parm{'port'} ) {
        $port = $parm{'port'};
    }
    if ( $parm{'server'} ) {
        $server = $parm{'server'};
    }
    if ( $parm{'newmodel'} ) {
        $newmodel = $parm{'newmodel'};
    }
    my $data;
    $data->{Port}     = $port;
    $data->{Server}   = $server;
    $data->{NewModel} = $newmodel;
    bless $data, $class;
    return $data;
}

sub dispatchDbLocation {
    my ( $this, $dbloc ) = @_;

    my $ua = LWP::UserAgent->new;
    $ua->timeout(60);
    $dbloc = uri_escape($dbloc);

    my $url
        = 'http://'
        . $this->{Server} . ':'
        . $this->{Port}
        . '/?type=sim&dbloc='
        . $dbloc
        . '&switchcg='
        . $this->{NewModel};

    #warn "$url\n";
    my $response = $ua->get($url);

    if ( $response->is_success ) {
        return $response->content;

        #do nothing later.
    }
    else {
        my $errMsg = $ENV{VCS_HOME} . "/bin/vcsMsgReport";
        system("$errMsg MERGE-SERVER-DB-LOC");
        return undef;
    }
}

1;
