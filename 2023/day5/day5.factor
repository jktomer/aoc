! Copyright (C) 2023 Jonathan Klabunde Tomer.
! See https://factorcode.org/license.txt for BSD license.
USING: ;
IN: day5

TUPLE: mapping { dest string } { ranges sequence } ;
TUPLE: mapping-range { start integer } { end integer } { dest-start integer} ;

: parse-seeds ( lines -- seeds lines' ) [ first "seeds: ] ;
: parse ( lines -- seeds maps ) [ empty? not ] filter parse-seeds parse-maps ;
