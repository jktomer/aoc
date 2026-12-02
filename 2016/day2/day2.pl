#!/usr/bin/perl

my @normalkeys = (
            [1, 2, 3],
            [4, 5, 6],
            [7, 8, 9]);

my @crazykeys = (
                 [undef, undef,   1  , undef, undef],
                 [undef,   2  ,   3  ,   4  , undef],
                 [  5  ,   6  ,   7  ,   8  ,   9  ],
                 [undef,  'A' ,  'B' ,  'C' , undef],
                 [undef, undef,  'D' , undef, undef]
                );

sub code(\@\@) {
    my ($keys, $instrs) = @_;
    my ($x, $y);

 Search:
    for my $yy (0..$#$keys) {
        for my $xx(0..$#{$keys->[$yy]}) {
            if ($keys->[$yy][$xx] == 5) {
                ($x, $y) = ($xx, $yy);
                last Search;
            }
        }
    }

    my $code;
    for my $line (@$instrs) {
        for my $char (split(//, $line)) {
            if ($char eq 'U')    { $y-- if $y > 0               and defined $keys->[$y - 1][$x]    ; }
            elsif ($char eq 'D') { $y++ if $y < $#{$keys}       and defined $keys->[$y + 1][$x]    ; }
            elsif ($char eq 'L') { $x-- if $x > 0               and defined $keys->[$y]    [$x - 1]; }
            elsif ($char eq 'R') { $x++ if $x < $#{$keys->[$y]} and defined $keys->[$y]    [$x + 1]; }
        }
        $code .= $keys->[$y][$x];
    }
    return $code;
}

my @instructions = (<>);
print code(@normalkeys, @instructions), "\n";
print code(@crazykeys, @instructions), "\n";
