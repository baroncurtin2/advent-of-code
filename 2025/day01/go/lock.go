package main

import "math"

type CountingMethod int

const (
	CountingMethodLand CountingMethod = iota
	CountingMethodCross
)

type Lock struct {
	dialSize  int
	position  int
	zeroCount int
}

func NewLock(dialSize int) *Lock {
	return &Lock{
		dialSize:  dialSize,
		position:  50,
		zeroCount: 0,
	}
}

func (l *Lock) Rotate(rotation *Rotation, method CountingMethod) {
	if method == CountingMethodCross {
		l.zeroCount += l.zeroCrossings(rotation)
	} else if method == CountingMethodLand && l.position == 0 {
		l.zeroCount++
	}

	l.position = l.finalPosition(rotation)
}

func (l *Lock) finalPosition(rotation *Rotation) int {
	return (l.position + rotation.moves*rotation.direction) % l.dialSize
}

func (l *Lock) zeroCrossings(rotation *Rotation) int {
	start := l.position
	end := l.position + rotation.moves*rotation.direction

	if rotation.direction == 1 {
		return int(
			math.Floor(float64(end)/float64(l.dialSize)) -
				math.Floor(float64(start)/float64(l.dialSize)),
		)
	} else {
		return int(
			math.Floor(float64(-end)/float64(l.dialSize)) -
				math.Floor(float64(-start)/float64(l.dialSize)),
		)
	}
}
