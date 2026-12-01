package main

import (
	"bufio"
	"fmt"
	"slices"
	"strconv"
	"os"
)

func main() {
	s := bufio.NewScanner(os.Stdin)

	counts := []int{}
	for s.Scan() {
		n, err := strconv.Atoi(s.Text())
		if err != nil {
			fmt.Println(err)
			os.Exit(1)
		}
		if len(counts) <= n {
			counts = append(counts, make([]int, n + 1 - len(counts))...)
		}
		counts[n]++
	}

	common := make([]int, len(counts))
	for i := 0; i < len(common); i++ {
		common[i] = i
	}
	slices.SortFunc(common, func(i, j int) int { return counts[j] - counts[i] })

	fmt.Println(common[0] * common[1] * common[2])

	last := len(common) - 1
	for counts[common[last]] == 0 {
		last--
	}
	fmt.Println(common[last] * common[last - 1] * common[last - 2])
}
