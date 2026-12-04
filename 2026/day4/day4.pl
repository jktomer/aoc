#!/usr/bin/perl
use strict;

my @colors = qw/r o y g b v/;
my $ncolors = @colors;

my $total;
while (<>) {
    chomp;

    for my $l (1 .. length($_)) {
        my $bad;
    Pos:
        for my $i (0 .. $l - 1) {
            my $expected;
            for my $d (0 .. (length($_) - $i - 1) / $l) {
                my $c = substr $_, $l * $d + $i, 1;
                next if $c eq '?';
                $expected = $c unless defined $expected;
                $bad = 1 and last Pos unless $expected eq $c;
            }
        }
        next if $bad;
        $total += $l;
        last;
    }
}

print "$total\n";
