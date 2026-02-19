import { readFileSync } from "fs";
import { join } from "path";

function part1(data: string): string {
  return "not implemented";
}

function part2(data: string): string {
  return "not implemented";
}

const inputPath = join(import.meta.dir, "../input.txt");
const data = readFileSync(inputPath, "utf-8").trim();
console.log(`Part 1: ${part1(data)}`);
console.log(`Part 2: ${part2(data)}`);
