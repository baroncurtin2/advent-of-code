mod lock;
mod rotation;

use lock::Lock;
use std::fs::File;
use std::io::{BufRead, BufReader};

use crate::rotation::Rotation;

fn part1(reader: impl BufRead) -> usize {
    let mut lock = Lock::new(100);

    for line in reader.lines() {
        let line = line.expect("Failed to read line");
        let rotation = Rotation::from_str(&line);
        lock.rotate(&rotation, lock::CountingMethod::Land);
    }

    lock.zero_count
}

fn part2(reader: impl BufRead) -> usize {
    let mut lock = Lock::new(100);

    for line in reader.lines() {
        let line = line.expect("Failed to read line");
        let rotation = Rotation::from_str(&line);
        lock.rotate(&rotation, lock::CountingMethod::Cross);
    }

    lock.zero_count
}

fn main() {
    let file = File::open("../input.txt").expect("Failed to open input.txt");
    println!("Part 1: {}", part1(BufReader::new(&file)));

    // need to rewind for part2
    let file = File::open("../input.txt").expect("Failed to open input.txt");
    println!("Part 2: {}", part2(BufReader::new(&file)));
}
