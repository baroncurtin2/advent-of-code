#!/usr/bin/env bash
# scaffold.sh - Advent of Code scaffolding for Python, Go, Rust, TypeScript
# Usage (via Makefile): make scaffold YEAR=2025 DAY=01
# Usage (direct):       ./scaffold.sh all 2025 01
#                       ./scaffold.sh python 2025 01

set -euo pipefail

scaffold_python() {
    local year="$1"
    local day="$2"
    local dir="${year}/day${day}/python"

    echo "Scaffolding Python for ${year}/day${day}..."
    mkdir -p "${dir}"

    cat > "${dir}/pyproject.toml" << EOF
[project]
name = "aoc-${year}-day${day}"
version = "0.1.0"
requires-python = ">=3.12"
EOF

    cat > "${dir}/solution.py" << 'EOF'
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
EOF

    echo "  Python scaffolded at ${dir}"
}

scaffold_go() {
    local year="$1"
    local day="$2"
    local dir="${year}/day${day}/go"

    echo "Scaffolding Go for ${year}/day${day}..."
    mkdir -p "${dir}"

    cat > "${dir}/go.mod" << EOF
module aoc/${year}/day${day}

go 1.23
EOF

    cat > "${dir}/main.go" << 'EOF'
package main

import (
	"fmt"
	"os"
	"strings"
)

func part1(data string) string {
	return "not implemented"
}

func part2(data string) string {
	return "not implemented"
}

func main() {
	raw, err := os.ReadFile("../input.txt")
	if err != nil {
		fmt.Fprintf(os.Stderr, "error reading input: %v\n", err)
		os.Exit(1)
	}
	data := strings.TrimSpace(string(raw))
	fmt.Printf("Part 1: %s\n", part1(data))
	fmt.Printf("Part 2: %s\n", part2(data))
}
EOF

    echo "  Go scaffolded at ${dir}"
}

scaffold_rust() {
    local year="$1"
    local day="$2"
    local dir="${year}/day${day}/rust"

    echo "Scaffolding Rust for ${year}/day${day}..."
    mkdir -p "${dir}/src"

    cat > "${dir}/Cargo.toml" << EOF
[package]
name = "aoc-${year}-day${day}"
version = "0.1.0"
edition = "2021"
EOF

    cat > "${dir}/src/main.rs" << 'EOF'
use std::fs;

fn part1(_data: &str) -> String {
    "not implemented".to_string()
}

fn part2(_data: &str) -> String {
    "not implemented".to_string()
}

fn main() {
    let data = fs::read_to_string("../input.txt")
        .expect("Failed to read input.txt");
    let data = data.trim();
    println!("Part 1: {}", part1(data));
    println!("Part 2: {}", part2(data));
}
EOF

    echo "  Rust scaffolded at ${dir}"
}

scaffold_typescript() {
    local year="$1"
    local day="$2"
    local dir="${year}/day${day}/typescript"

    echo "Scaffolding TypeScript for ${year}/day${day}..."
    mkdir -p "${dir}"

    cat > "${dir}/package.json" << EOF
{
  "name": "aoc-${year}-day${day}",
  "version": "0.1.0",
  "module": "solution.ts",
  "scripts": {
    "start": "bun run solution.ts"
  },
  "devDependencies": {
    "@types/bun": "latest"
  }
}
EOF

    cat > "${dir}/solution.ts" << 'EOF'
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
EOF

    echo "  TypeScript scaffolded at ${dir}"
}

scaffold_all() {
    local year="$1"
    local day="$2"

    # Zero-pad day to 2 digits (handles 08/09 correctly via decimal forcing)
    day=$(printf "%02d" "$((10#$day))")

    local input_dir="${year}/day${day}"
    mkdir -p "${input_dir}"
    if [ ! -f "${input_dir}/input.txt" ]; then
        touch "${input_dir}/input.txt"
        echo "  Created placeholder ${input_dir}/input.txt"
    fi

    scaffold_python     "${year}" "${day}"
    scaffold_go         "${year}" "${day}"
    scaffold_rust       "${year}" "${day}"
    scaffold_typescript "${year}" "${day}"

    echo ""
    echo "Done! Scaffolded ${year}/day${day} for all 4 languages."
    echo "Add your puzzle input to ${input_dir}/input.txt, then run:"
    echo "  make run-all YEAR=${year} DAY=${day}"
}

# Allow direct execution (not just sourcing)
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    CMD="${1:-}"
    YEAR="${2:-}"
    DAY="${3:-}"

    if [[ -z "${YEAR}" || -z "${DAY}" ]]; then
        echo "Usage: $0 {python|go|rust|typescript|all} YEAR DAY"
        exit 1
    fi

    case "$CMD" in
        python)     scaffold_python     "${YEAR}" "$(printf "%02d" "$((10#$DAY))")" ;;
        go)         scaffold_go         "${YEAR}" "$(printf "%02d" "$((10#$DAY))")" ;;
        rust)       scaffold_rust       "${YEAR}" "$(printf "%02d" "$((10#$DAY))")" ;;
        typescript) scaffold_typescript "${YEAR}" "$(printf "%02d" "$((10#$DAY))")" ;;
        all)        scaffold_all        "${YEAR}" "${DAY}" ;;
        *)
            echo "Usage: $0 {python|go|rust|typescript|all} YEAR DAY"
            exit 1
            ;;
    esac
fi
