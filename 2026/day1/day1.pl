#!/usr/bin/perl

my @counts;
while (<>) {
    $counts[$_]++;
}

my @common = sort { $counts[$b] <=> $counts[$a] } (0..$#counts);
print $common[0] * $common[1] * $common[2], "\n";

my $last = $#common;
$last-- until $counts[$common[$last]];

print $common[$last] * $common[$last - 1] * $common[$last - 2], "\n";
