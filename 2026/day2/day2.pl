#!/usr/bin/perl
use strict;

my $waypoints = 'roygbv';


my $instructions = <>;
chomp $instructions;
my @instructions = map { index($waypoints, $_) } split(//, $instructions);

sub dist(@) {
    my ($where, $distance) = (0, 0);
    for my $next (@_) {
        $distance += ($next + length($waypoints) - $where - 1) % length($waypoints) + 1;
        $where = $next;
    }
    $distance;
}

print dist(@instructions), "\n";
my @best = sort { ($b or length($waypoints) + 1) <=> ($a or length($waypoints) + 1) } @instructions;
print dist(@best), "\n";
