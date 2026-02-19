package main

import "strconv"

type Rotation struct {
	direction int
	moves     int
}

func NewRotation(direction int, moves int) Rotation {
	return Rotation{
		direction: direction,
		moves:     moves,
	}
}

func NewRotationFromString(s string) *Rotation {
	if s == "" {
		return nil
	}

	direction := 0
	moves := 0

	if s[0] == 'L' {
		direction = -1
	} else {
		direction = 1
	}

	moves, _ = strconv.Atoi(s[1:])
	return &Rotation{
		direction: direction,
		moves:     moves,
	}
}
