#!/usr/bin/perl
use strict;

use List::Util "max";

my %connections;

while (<>) {
    chomp;
    my ($a, $bs) = split /-/;
    for my $b (split /,/,$bs) {
        $connections{$a}{$b} = 1;
        $connections{$b}{$a} = 1;
    }
}

sub isCorner($) {
    scalar keys %{$connections{$_[0]}} == 2;
}

my $topleft;
for my $node (keys %connections) {
    next unless isCorner $node;
    $topleft = $node;
    last;
}

my @adj = keys %{$connections{$topleft}};
my %coords = (
                 $topleft => [0, 0],
                 $adj[0] => [1, 0],
                 $adj[1] => [0, 1],
                );

my %diag = map { $_ => 1 } map { grep { not $coords{$_} } keys %{$connections{$_}} } @adj;
my @diag = keys %diag;

my %newdiag;
my $size;
while (keys %coords < keys %connections) {
    for my $node (@diag) {
        my @back = grep { $coords{$_} } keys %{$connections{$node}};
        $newdiag{$_}++ for keys %{$connections{$node}};
        if ($#back == 0) {
            # we're on an edge; our coords are one more than the nonzero coord of the edge we're adjacent to
            if ($coords{$back[0]}[0] == 0) {
                $coords{$node} = [0, $coords{$back[0]}[1] + 1];
            } else {
                $coords{$node} = [$coords{$back[0]}[0] + 1, 0];
            }
        } else {
            # we're not on an edge; our coords are the elementwise max of the
            # coords of the nodes on the previous diagonal we're adjacent to
            $coords{$node} = [max(map {$coords{$_}[0]} @back), max(map {$coords{$_}[1]} @back)];
        }
        $size = $coords{$node}[0] if $size < $coords{$node}[0];
        
    }
    @diag = grep { not $coords{$_} }  keys %newdiag;
}

my ($x1, $y1, $x2, $y2, $x3, $y3, $x, $y) = (@{$coords{1}}, @{$coords{2}}, @{$coords{3}}, @{$coords{2026}});
sub good() {
    return (($x1 - $x2 == 18) &&
        ($y1 - $y2 == -29) &&
        ($x1 - $x3 == -9) &&
        ($y1 - $y3 == -5));
}

sub rotate(\$\$) {
    my ($x, $y) = @_;
    ($$x, $$y) = ($$y, $size - $$x);
}

for my $node (keys %coords) {
    print "$node\n" if $coords{$node}[0] == $size / 2 and $coords{$node}[1] == $size / 2;
}

for (1..4) {
    last if good;
    rotate $x1, $y1;
    rotate $x2, $y2;
    rotate $x3, $y3;
    rotate $x, $y;
}

($y1, $y2, $y3, $y) = ($size - $y1, $size - $y2, $size - $y3, $size - $y) unless good;

for (1..4) {
    last if good;
    rotate $x1, $y1;
    rotate $x2, $y2;
    rotate $x3, $y3;
    rotate $x, $y;
}

die unless good;

print $x + 47 - $x1, ",", $y + 30 - $y1, "\n";
