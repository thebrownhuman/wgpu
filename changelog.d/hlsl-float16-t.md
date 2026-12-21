+++
category = "changes"
area = "naga"
+++

The HLSL backend writes `f16` as `float16_t` instead of `half`. DXC treats `half` as a 32-bit `float` when `-enable-16bit-types` is not passed, so a missing flag now fails to compile instead of silently changing buffer layouts.
