use super::{module_entry_case, ShaderBuffer, ShaderTest};

const GUARD: u32 = 0x5a5a_5a5a;
const PLANES: usize = 8;
const COUNT: usize = 5;

type Plane<T, const N: usize, const M: usize> = [[[[[T; 3]; N]; M]; N]; 2];

fn case<T: bytemuck::Pod + std::fmt::Debug + PartialEq, const N: usize, const M: usize>(
    ty: &str,
    guard: T,
    seed: impl Fn(i32) -> T,
    cast: impl Fn(i32) -> T,
) -> ShaderTest {
    let input: [Plane<T, N, M>; PLANES] = std::array::from_fn(|plane| {
        std::array::from_fn(|slice| {
            std::array::from_fn(|first| {
                std::array::from_fn(|middle| {
                    std::array::from_fn(|last| {
                        let row = (((plane * 2 + slice) * N + first) * M + middle) * N + last;
                        std::array::from_fn(|column| seed((row * 3 + column) as i32 - 400))
                    })
                })
            })
        })
    });
    let initial = [guard; (1 + PLANES * 3 + 1) * 2];
    let mut expected = initial;
    for (lane, plane) in input.iter().take(COUNT).enumerate() {
        let base = (1 + lane * 3) * 2;
        expected[base..base + 4].copy_from_slice(&[
            plane[1][N - 1][M - 1][N - 1][2],
            cast(lane as i32 + 1),
            cast((10 * N + M) as i32),
            cast((N * M * N * 24) as i32),
        ]);
    }
    module_entry_case(
        "repeated extents specialize independent extents and preserve plane strides",
        include_str!("../../../../../naga/tests/in/cuda/dependent-multi-axis-runtime.cu"),
        [4, 1, 1],
        &format!("multi_axis_rows<{ty},{N},{M}>"),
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
        case::<i32, 2, 3>("int", GUARD as i32, |value| value, |value| value),
        case::<f32, 3, 2>(
            "float",
            f32::from_bits(GUARD),
            |value| value as f32 * 0.25,
            |value| value as f32,
        ),
    ]
}
