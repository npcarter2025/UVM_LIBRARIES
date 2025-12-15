#!/usr/bin/perl -w
use strict;

package VtgForkFunc;

sub new {
    my ( $this, %parm ) = @_;
    my $class = ref($this) || $this;
    my $data = {};
    bless $data, $class;
    return $data;
}

sub createChild {
    my ( $this, $func, @args ) = @_;
    my $pid = fork();

    if ( $pid == 0 ) {
        &{$func}(@args);
    }
    return $pid;

}

1;
