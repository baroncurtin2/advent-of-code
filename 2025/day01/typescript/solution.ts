import Lock, { CountingMethod } from "./lock";
import Rotation from "./rotation";
import path from "path";

async function part1(lines: AsyncGenerator<string>): Promise<number> {
  const lock = new Lock(100);

  for await (const line of lines) {
    const rotation = Rotation.fromString(line);
    lock.Rotate(rotation, CountingMethod.Land);
  }

  return lock.zeroCount;
}

async function part2(lines: AsyncGenerator<string>): Promise<number> {
  const lock = new Lock(100);

  for await (const line of lines) {
    const rotation = Rotation.fromString(line);
    lock.Rotate(rotation, CountingMethod.Cross);
  }

  return lock.zeroCount;
}

async function* streamLines(stream: ReadableStream) {
  const decoder = new TextDecoder();
  let buffer = "";

  for await (const chunk of stream) {
    buffer += decoder.decode(chunk, { stream: true });
    const lines = buffer.split("\n");
    buffer = lines.pop() || "";

    for (const line of lines) {
      yield line;
    }
  }

  // Yield the last line if it exists
  if (buffer) {
    yield buffer;
  }
}

const inputPath = path.join(import.meta.dir, "../input.txt");
const file = Bun.file(inputPath);
const stream1 = file.stream();

console.log(`Part 1: ${await part1(streamLines(stream1))}`);

const stream2 = file.stream();
console.log(`Part 2: ${await part2(streamLines(stream2))}`);
