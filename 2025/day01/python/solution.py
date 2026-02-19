from __future__ import annotations

import logging
from dataclasses import dataclass
from enum import Enum, auto
from pathlib import Path
from typing import Generator, TypeAlias

FileIterator: TypeAlias = Generator[str, None, None]


class CountingMethod(Enum):
    LAND = auto()
    CROSS = auto()


logging.basicConfig(
    level=logging.INFO, format="%(asctime)s - %(levelname)s - %(message)s"
)


@dataclass
class Lock:
    dial_size: int
    position: int = 50
    zero_count: int = 0

    def rotate(self, rotation: Rotation, method: CountingMethod = CountingMethod.LAND):
        if method == CountingMethod.CROSS:
            self.zero_count += self._zero_crossings(rotation)
        elif method == CountingMethod.LAND and self.position == 0:
            self.zero_count += 1

        self.position = self._final_position(rotation)

    def _final_position(self, rotation: Rotation) -> int:
        return (self.position + rotation.moves * rotation.direction) % self.dial_size

    def _zero_crossings(self, rotation: Rotation) -> int:
        start = self.position
        end = self.position + rotation.moves * rotation.direction

        if rotation.direction == 1:
            return (end // self.dial_size) - (start // self.dial_size)

        else:
            return (-end // self.dial_size) - (-start // self.dial_size)


@dataclass
class Rotation:
    direction: int
    moves: int

    @classmethod
    def from_str(cls, string: str) -> "Rotation":
        str_direction, moves = string[0], string[1:]
        direction = 1 if str_direction == "R" else -1

        return cls(direction, int(moves))


def iter_lines(file_path: Path) -> FileIterator:
    with file_path.open() as file:
        for line in file:
            yield line.rstrip("\n").strip()


def part1(lines: FileIterator) -> int:
    """Solve part 1."""
    lock = Lock(100)

    for line in lines:
        logging.debug(f"Processing line: {line}")
        rotation = Rotation.from_str(line)
        lock.rotate(rotation)

    return lock.zero_count


def part2(lines: FileIterator) -> int:
    """Solve part 2."""
    lock = Lock(100)

    for line in lines:
        logging.debug(f"Processing line: {line}")
        rotation = Rotation.from_str(line)
        lock.rotate(rotation, CountingMethod.CROSS)

    return lock.zero_count


if __name__ == "__main__":
    input_path = Path(__file__).parent / "../input.txt"
    lines = iter_lines(input_path)
    print(f"Part 1: {part1(lines)}")

    lines = iter_lines(input_path)
    print(f"Part 2: {part2(lines)}")
