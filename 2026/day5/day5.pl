#!/usr/bin/perl
use strict;

my $buttons = <>;
print "$buttons\n";
my @buttons = map { /\[(.*)\]/ } split(/ /, $buttons);

my @q = ([0, 0]);
my %vals;
my ($part1, $part2);

while (@q) {
    my $next = shift @q;
    my ($value, $depth) = @$next;
    next if $vals{$value}++;
    next if length($value) > 4;
    $part1 += $value unless $depth > 3;
    $part2 += $value;

    for my $button (@buttons) {
        my $newValue;
        if ($button =~ /^\d+$/) {
            $newValue = ($value || "") . $button;
        } elsif ($button =~ /^\*(\d+)$/) {
            $newValue = $value * $1;
        } elsif ($button =~ /^\/(\d+)$/) {
            $newValue = int($value / $1);
        } elsif (my ($old, $new) = ($button =~ /^(\d+)->(\d+)$/)) {
            $newValue = ($value =~ s/$old/$new/gr);
        } elsif ($button eq 'oct') {
            $newValue = sprintf "%o", $value;
        } elsif ($button eq 'bksp') {
            $newValue = substr($value, 0, length($value) - 1);
        } else {
            die "unknown button [$button]\n";
        }

        $newValue = 0 unless $newValue > 0;

        push @q, [$newValue, $depth + 1];
    }
}

print "$part1\n$part2\n";
