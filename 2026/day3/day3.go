package main

import (
	"bufio"
	"fmt"
	"os"
)

func main() {
	s := bufio.NewScanner(os.Stdin)
	var m [][]byte
	for s.Scan() {
		m = append(m, []byte(s.Text()))
	}

	squares, rsquares := 0, 0
	
	for y0, l := range m {
		for x0, c := range l {
			if c != '#' {
				continue
			}
			for dy := 0; dy < len(m) - y0 && dy <= x0; dy++ {
				y1 := y0 + dy
				for dx := 1; dx < len(m) - x0 && dx < len(m) - y1; dx++ {
					x1 := x0 + dx
					x2, y2 := x0 - dy, y0 + dx
					x3, y3 := x1 - dy, y1 + dx

					if m[y1][x1] == '#' && m[y2][x2] == '#' && m[y3][x3] == '#' {
						rsquares++
						if dy == 0 {
							squares++
						}
					}
				}
			}
		}
	}

	fmt.Println(squares)
	fmt.Println(rsquares)
}
