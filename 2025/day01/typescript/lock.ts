import Rotation from "./rotation";

enum CountingMethod {
  Land,
  Cross,
}

class Lock {
  #dialSize: number;
  #position: number = 50;
  zeroCount: number = 0;

  constructor(dialSize: number) {
    this.#dialSize = dialSize;
  }

  Rotate(rotation: Rotation, method: CountingMethod) {
    if (method == CountingMethod.Cross) {
      this.zeroCount += this.#zeroCrossings(rotation);
    } else if (method == CountingMethod.Land && this.#position == 0) {
      this.zeroCount++;
    }

    this.#position = this.#finalPosition(rotation);
  }

  #zeroCrossings(rotation: Rotation): number {
    let start = this.#position;
    let end = this.#position + rotation.moves * rotation.direction;

    if (rotation.direction == 1) {
      return (
        Math.floor(end / this.#dialSize) - Math.floor(start / this.#dialSize)
      );
    } else {
      return (
        Math.floor(-end / this.#dialSize) - Math.floor(-start / this.#dialSize)
      );
    }
  }

  #finalPosition(rotation: Rotation): number {
    return (
      (this.#position + rotation.moves * rotation.direction) % this.#dialSize
    );
  }
}

export { Lock as default, CountingMethod };
