use super::{module_entry_case, ShaderBuffer, ShaderTest};

const GUARD: u32 = 0x5a5a_5a5a;
const ROWS: usize = 8;
const COUNT: usize = 5;

fn case<T: bytemuck::Pod + std::fmt::Debug + PartialEq>(
    entry: &str,
    guard: T,
    seed: impl Fn(i32) -> T,
    cast: impl Fn(i32) -> T,
) -> ShaderTest {
    let input: [[T; 2]; ROWS] = std::array::from_fn(|row| {
        std::array::from_fn(|column| seed((row * 7 + column * 2) as i32 - 40))
    });
    let initial = [guard; (1 + ROWS * 4 + 1) * 2];
    let mut expected = initial;
    for (lane, window) in input.windows(4).take(COUNT).enumerate() {
        let base = (1 + lane * 4) * 2;
        expected[base..base + 6].copy_from_slice(&[
            window[3][0],
            window[2][0],
            window[1][1],
            window[3][1],
            cast(lane as i32 + 1),
            window[3][0],
        ]);
    }
    module_entry_case(
        "wide pointer offsets preserve guarded row addresses",
        include_str!(
            "../../../../../naga/tests/in/cuda/portable-constant-pointer-offsets-runtime.cu"
        ),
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
            "portable_offsets<int>",
            GUARD as i32,
            |value| value,
            |value| value,
        ),
        case(
            "portable_offsets<float>",
            f32::from_bits(GUARD),
            |value| value as f32 * 0.25,
            |value| value as f32,
        ),
    ]
}
