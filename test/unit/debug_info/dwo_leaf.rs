#[inline(never)]
pub fn twice(value: u32) -> u32 {
    std::hint::black_box(value) * 2
}

pub mod extra {
    #[inline(never)]
    pub fn identity(value: u32) -> u32 {
        std::hint::black_box(value)
    }
}
