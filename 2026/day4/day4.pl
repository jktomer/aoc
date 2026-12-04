#!/usr/bin/perl
use strict;

my @colors = qw/r o y g b v/;
my $ncolors = @colors;

my $total;

sub barcode($) {
    my $req = shift;

    for my $l (1 .. length($req)) {
        my $bad;
    Pos:
        for my $i (0 .. $l - 1) {
            my $expected;
            for my $d (0 .. (length($req) - $i - 1) / $l) {
                my $c = substr $req, $l * $d + $i, 1;
                next if $c eq '?';
                $expected = $c unless defined $expected;
                $bad = 1 and last Pos unless $expected eq $c;
            }
        }
        next if $bad;
        return $l;
    }
}

my $big;
while (<>) {
    chomp;

    $total += barcode $_;
    $big .= $_;
}

print "$total\n";
print barcode $big, "\n";
