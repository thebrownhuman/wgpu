Texture2D<float4> image_2d : register(t0);
Texture2DMS<float4> image_ms : register(t1);
RWTexture2D<unorm float4> image_storage : register(u2);
ByteAddressBuffer buf : register(t3);

float gen_NagaMipDimensions2D(Texture2D<float4> t, uint level)
{
    return (float(level) + 1.0);
}

uint gen_NagaMSNumSamples2D()
{
    return 1u;
}

uint gen_NagaRWDimensions2D()
{
    return 2u;
}

uint gen_NagaBufferLength()
{
    return 3u;
}

uint2 NagaMipDimensions2D(Texture2D<float4> tex, uint mip_level)
{
    uint4 ret;
    tex.GetDimensions(mip_level, ret.x, ret.y, ret.z);
    return ret.xy;
}

uint NagaMSNumSamples2D(Texture2DMS<float4> tex)
{
    uint4 ret;
    tex.GetDimensions(ret.x, ret.y, ret.z);
    return ret.z;
}

uint2 NagaRWDimensions2D(RWTexture2D<unorm float4> tex)
{
    uint4 ret;
    tex.GetDimensions(ret.x, ret.y);
    return ret.xy;
}

uint NagaBufferLength(ByteAddressBuffer buffer)
{
    uint ret;
    buffer.GetDimensions(ret);
    return ret;
}

[numthreads(1, 1, 1)]
void queries()
{
    uint2 dim = NagaMipDimensions2D(image_2d, int(1));
    const float _e5 = gen_NagaMipDimensions2D(image_2d, 1u);
    const uint _e8 = gen_NagaMSNumSamples2D();
    uint samples = (NagaMSNumSamples2D(image_ms) + _e8);
    const uint _e13 = gen_NagaRWDimensions2D();
    uint storage_dim = (NagaRWDimensions2D(image_storage).x + _e13);
    const uint _e17 = gen_NagaBufferLength();
    uint len = (((NagaBufferLength(buf) - 0) / 4) + _e17);
    return;
}
