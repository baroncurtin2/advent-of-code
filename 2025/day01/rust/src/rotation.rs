pub struct Rotation {
    pub direction: isize,
    pub moves: isize,
}

impl Rotation {
    pub fn from_str(input: &str) -> Self {
        let direction = match input.chars().next().unwrap() {
            'L' => -1,
            'R' => 1,
            _ => panic!("Invalid rotation direction"),
        };
        let moves = input[1..].parse().unwrap();
        Self { direction, moves }
    }
}
