package main

import (
	"aoc/2025/day01/pkg"
	"bufio"
	"fmt"
	"log"
	"os"
)

func part1(scanner *bufio.Scanner) int {
	lock := pkg.NewLock(100)

	for scanner.Scan() {
		line := scanner.Text()
		if line == "" {
			continue
		}

		rotation := pkg.NewRotationFromString(line)
		lock.Rotate(rotation, pkg.CountingMethodLand)
	}

	return lock.ZeroCount
}

func part2(scanner *bufio.Scanner) int {
	lock := pkg.NewLock(100)

	for scanner.Scan() {
		line := scanner.Text()
		if line == "" {
			continue
		}

		rotation := pkg.NewRotationFromString(line)
		lock.Rotate(rotation, pkg.CountingMethodCross)
	}

	return lock.ZeroCount
}

func main() {
	file1, err := os.Open("../input.txt")
	if err != nil {
		log.Fatal(err)
	}
	defer file1.Close()

	scanner := bufio.NewScanner(file1)
	fmt.Printf("Part 1: %d\n", part1(scanner))

	file2, err := os.Open("../input.txt")
	if err != nil {
		log.Fatal(err)
	}
	defer file2.Close()

	scanner = bufio.NewScanner(file2)
	fmt.Printf("Part 2: %d\n", part2(scanner))
}
