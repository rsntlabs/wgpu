use super::{module_entry_case, ShaderBuffer, ShaderTest};

const GUARD: u32 = 0x5a5a_5a5a;
const LANES: usize = 8;
const COUNT: usize = 5;

fn case<T: bytemuck::Pod + std::fmt::Debug + PartialEq>(
    entry: &str,
    cast: impl Fn(u32) -> T,
) -> ShaderTest {
    let initial = [cast(GUARD); (1 + LANES * 4 + 1) * 2];
    let mut expected = initial;
    for lane in 0..COUNT {
        let base = (1 + lane * 4) * 2;
        let stamp = (lane as u32 + 1) * 4;
        expected[base..base + 6].copy_from_slice(&[
            cast(3),
            cast(7),
            cast(2),
            cast(12),
            cast(stamp + 20),
            cast(stamp),
        ]);
    }
    module_entry_case(
        "exact wide local initializers preserve scalar values and evaluation order",
        include_str!(
            "../../../../../naga/tests/in/cuda/portable-constant-scalar-initializers-runtime.cu"
        ),
        [4, 1, 1],
        entry,
        &expected,
    )
    .module_buffers(
        vec![
            ShaderBuffer::new(
                0,
                wgpu::BufferBindingType::Storage { read_only: false },
                &initial,
            ),
            ShaderBuffer::new(
                1,
                wgpu::BufferBindingType::Uniform,
                &[COUNT as u32, 777, 888, 999],
            ),
        ],
        0,
        [2, 1, 1],
    )
}

pub(super) fn cases() -> Vec<ShaderTest> {
    vec![
        case("portable_initializers<int>", |value| value as i32),
        case("portable_initializers<unsigned>", |value| value),
    ]
}
