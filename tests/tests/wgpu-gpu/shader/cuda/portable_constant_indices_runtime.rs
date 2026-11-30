use super::{module_entry_case, ShaderBuffer, ShaderTest};

const GUARD: u32 = 0x5a5a_5a5a;
const PLANES: usize = 8;
const COUNT: usize = 5;

fn case<T: bytemuck::Pod + std::fmt::Debug + PartialEq + std::ops::Add<Output = T>>(
    entry: &str,
    guard: T,
    seed: impl Fn(i32) -> T,
    cast: impl Fn(i32) -> T,
) -> ShaderTest {
    let input: [[[T; 4]; 2]; PLANES] = std::array::from_fn(|plane| {
        std::array::from_fn(|row| {
            std::array::from_fn(|column| seed((plane * 8 + row * 4 + column) as i32 - 170))
        })
    });
    let initial = [guard; (1 + PLANES * 3 + 1) * 2];
    let mut expected = initial;
    for (lane, plane) in input.iter().take(COUNT).enumerate() {
        let base = (1 + lane * 3) * 2;
        let sample = plane[1][3] + cast(23);
        expected[base..base + 4].copy_from_slice(&[
            sample,
            sample,
            cast(lane as i32 + 1),
            cast(13),
        ]);
    }
    module_entry_case(
        "wide indices match narrow fixed-array indices and preserve evaluation",
        include_str!("../../../../../naga/tests/in/cuda/portable-constant-indices-runtime.cu"),
        [4, 1, 1],
        entry,
        &expected,
    )
    .module_buffers(
        vec![
            ShaderBuffer::new(
                0,
                wgpu::BufferBindingType::Storage { read_only: true },
                &input,
            ),
            ShaderBuffer::new(
                1,
                wgpu::BufferBindingType::Storage { read_only: false },
                &initial,
            ),
            ShaderBuffer::new(
                2,
                wgpu::BufferBindingType::Uniform,
                &[COUNT as u32, 777, 888, 999],
            ),
        ],
        1,
        [2, 1, 1],
    )
}

pub(super) fn cases() -> Vec<ShaderTest> {
    vec![
        case(
            "portable_indices<int>",
            GUARD as i32,
            |value| value,
            |value| value,
        ),
        case(
            "portable_indices<float>",
            f32::from_bits(GUARD),
            |value| value as f32 * 0.25,
            |value| value as f32,
        ),
    ]
}
