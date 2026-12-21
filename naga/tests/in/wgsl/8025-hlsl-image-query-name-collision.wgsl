@group(0) @binding(0)
var image_2d: texture_2d<f32>;
@group(0) @binding(1)
var image_ms: texture_multisampled_2d<f32>;
@group(0) @binding(2)
var image_storage: texture_storage_2d<rgba8unorm, write>;
@group(0) @binding(3)
var<storage> buf: array<u32>;

fn NagaMipDimensions2D(t: texture_2d<f32>, level: u32) -> f32 {
    return f32(level) + 1.0;
}

fn NagaMSNumSamples2D() -> u32 {
    return 1u;
}

fn NagaRWDimensions2D() -> u32 {
    return 2u;
}

fn NagaBufferLength() -> u32 {
    return 3u;
}

@compute @workgroup_size(1)
fn queries() {
    let dim = textureDimensions(image_2d, 1);
    let user = NagaMipDimensions2D(image_2d, 1);
    let samples = textureNumSamples(image_ms) + NagaMSNumSamples2D();
    let storage_dim = textureDimensions(image_storage).x + NagaRWDimensions2D();
    let len = arrayLength(&buf) + NagaBufferLength();
}
