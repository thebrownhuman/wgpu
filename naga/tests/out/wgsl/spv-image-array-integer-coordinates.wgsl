@group(0) @binding(0)
var gIn: texture_2d_array<f32>;
@group(0) @binding(1)
var gOut: texture_storage_2d_array<rgba32float,read_write>;

fn main_1() {
    let _e10 = textureLoad(gIn, vec2<i32>(vec3<i32>(0i, 0i, 0i).x, vec3<i32>(0i, 0i, 0i).y), i32(vec3<i32>(0i, 0i, 0i).z), 0i);
    textureStore(gOut, vec2<u32>(vec3<u32>(0u, 0u, 0u).x, vec3<u32>(0u, 0u, 0u).y), i32(vec3<u32>(0u, 0u, 0u).z), _e10);
    return;
}

@compute @workgroup_size(1, 1, 1)
fn main() {
    main_1();
}
