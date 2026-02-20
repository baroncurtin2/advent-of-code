class Rotation {
  direction: number;
  moves: number;

  constructor(direction: number, moves: number) {
    this.direction = direction;
    this.moves = moves;
  }

  static fromString(input: string): Rotation {
    const strDirection = input[0];
    const moves = input.slice(1);
    const direction = strDirection == "R" ? 1 : -1;

    return new Rotation(direction, parseInt(moves));
  }
}

export default Rotation;
