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
