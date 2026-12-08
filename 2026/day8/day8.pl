#!/usr/bin/perl

use strict;

my @lines = <>;
my ($seed, $start, $length) = map { chomp; (split /: /)[1] } @lines;
my $end = $start + $length;

sub passchar($) {
    my $i = shift;

    if ($i <= length($seed)) {
        return substr($seed, $i-1, 1);
    }
    my $step = int((1 + sqrt(8 * $i - 8 * length($seed) - 7)) / 2);
    my $lb = length($seed) + 1 + $step * ($step - 1) / 2;
    my $tlb = 2 * $step - 1;

    print "$i -> ", $lb + $tlb - $i, "\n";
    return passchar($lb + $tlb - $i);
}

sub password($$) {
    my ($start, $length) = @_;
    my $res;
    for my $i ($start..$start + $length - 1) {
        $res .= passchar($i);
    }
    $res;
}

print password($start, $length), "\n";
print password($start + 100000000000000, $length), "\n";
