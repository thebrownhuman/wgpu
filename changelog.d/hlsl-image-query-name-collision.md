+++
category = "bug-fixes"
area = "naga"
+++

In HLSL output, user functions named like the generated image query or buffer length helpers, such as `NagaMipDimensions2D`, are renamed instead of clashing with them.
