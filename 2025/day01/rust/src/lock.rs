use crate::rotation::Rotation;

#[derive(PartialEq)]
pub enum CountingMethod {
    Land,
    Cross,
}

pub struct Lock {
    dial_size: isize,
    position: isize,
    pub zero_count: usize,
}

impl Default for Lock {
    fn default() -> Self {
        Lock {
            dial_size: 100,
            position: 50,
            zero_count: 0,
        }
    }
}

impl Lock {
    pub fn new(dial_size: isize) -> Self {
        Lock {
            dial_size,
            ..Lock::default()
        }
    }

    pub fn rotate(&mut self, rotation: &Rotation, method: CountingMethod) {
        if method == CountingMethod::Cross {
            self.zero_count += self.zero_crossings(rotation);
        } else if method == CountingMethod::Land && self.position == 0 {
            self.zero_count += 1;
        }
        self.position = self.final_position(rotation);
    }

    fn zero_crossings(&self, rotation: &Rotation) -> usize {
        let start = self.position;
        let end = self.position + rotation.moves * rotation.direction;
        if rotation.direction == 1 {
            (end.div_euclid(self.dial_size) - start.div_euclid(self.dial_size)) as usize
        } else {
            ((-end).div_euclid(self.dial_size) - (-start).div_euclid(self.dial_size)) as usize
        }
    }

    fn final_position(&self, rotation: &Rotation) -> isize {
        (self.position + rotation.moves * rotation.direction).rem_euclid(self.dial_size)
    }
}
