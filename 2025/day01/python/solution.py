from pathlib import Path


def part1(data: str) -> str:
    """Solve part 1."""
    return "not implemented"


def part2(data: str) -> str:
    """Solve part 2."""
    return "not implemented"


if __name__ == "__main__":
    input_path = Path(__file__).parent / "../input.txt"
    data = input_path.read_text().strip()
    print(f"Part 1: {part1(data)}")
    print(f"Part 2: {part2(data)}")
