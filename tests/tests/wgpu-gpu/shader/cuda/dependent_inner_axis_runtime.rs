use super::{module_entry_case, ShaderBuffer, ShaderTest};

const GUARD: u32 = 0x5a5a_5a5a;
const PLANES: usize = 8;
const COUNT: usize = 5;

fn case<T: bytemuck::Pod + std::fmt::Debug + PartialEq, const WIDTH: usize>(
    ty: &str,
    input: &[[[[T; 3]; WIDTH]; 2]; PLANES],
    guard: T,
    cast: impl Fn(i32) -> T,
) -> ShaderTest {
    let initial = [guard; (1 + PLANES * 3 + 1) * 2];
    let mut expected = initial;
    for (lane, plane) in input.iter().take(COUNT).enumerate() {
        let base = (1 + lane * 3) * 2;
        expected[base..base + 4].copy_from_slice(&[
            plane[1][WIDTH - 1][2],
            cast(lane as i32 + 1),
            cast(WIDTH as i32),
            cast((WIDTH * 24) as i32),
        ]);
    }
    module_entry_case(
        "dependent inner extent preserves overload ordering and plane strides",
        include_str!("../../../../../naga/tests/in/cuda/dependent-inner-axis-runtime.cu"),
        [4, 1, 1],
        &format!("inner_axis_rows<{ty},{WIDTH}>"),
        &expected,
    )
    .module_buffers(
        vec![
            ShaderBuffer::new(
                0,
                wgpu::BufferBindingType::Storage { read_only: true },
                input,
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
    let seeds: [[[[i32; 3]; 4]; 2]; PLANES] = std::array::from_fn(|plane| {
        std::array::from_fn(|slice| {
            std::array::from_fn(|row| {
                std::array::from_fn(|column| {
                    (plane * 83 + slice * 41 + row * 9 + column * 2) as i32 - 360
                })
            })
        })
    });
    let int_input =
        seeds.map(|plane| plane.map(|[first, second, third, _]| [first, second, third]));
    let float_input =
        seeds.map(|plane| plane.map(|slice| slice.map(|row| row.map(|value| value as f32 * 0.25))));
    vec![
        case("int", &int_input, GUARD as i32, |value| value),
        case("float", &float_input, f32::from_bits(GUARD), |value| {
            value as f32
        }),
    ]
}
