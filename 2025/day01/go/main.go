package main

import (
	"bufio"
	"fmt"
	"log"
	"os"
)

func part1(scanner *bufio.Scanner) int {
	lock := NewLock(100)

	for scanner.Scan() {
		line := scanner.Text()
		if line == "" {
			continue
		}

		rotation := NewRotationFromString(line)
		lock.Rotate(rotation, CountingMethodLand)
	}

	return lock.zeroCount
}

func part2(scanner *bufio.Scanner) int {
	lock := NewLock(100)

	for scanner.Scan() {
		line := scanner.Text()
		if line == "" {
			continue
		}

		rotation := NewRotationFromString(line)
		lock.Rotate(rotation, CountingMethodCross)
	}

	return lock.zeroCount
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
