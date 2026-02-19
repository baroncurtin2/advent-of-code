package main

import (
	"fmt"
	"os"
	"strings"
)

func part1(data string) string {
	return "not implemented"
}

func part2(data string) string {
	return "not implemented"
}

func main() {
	raw, err := os.ReadFile("../input.txt")
	if err != nil {
		fmt.Fprintf(os.Stderr, "error reading input: %v\n", err)
		os.Exit(1)
	}
	data := strings.TrimSpace(string(raw))
	fmt.Printf("Part 1: %s\n", part1(data))
	fmt.Printf("Part 2: %s\n", part2(data))
}
