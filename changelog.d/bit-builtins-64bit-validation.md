+++
category = "bug-fixes"
area = "naga"
+++

The validator rejects 64-bit arguments to `countLeadingZeros`, `countTrailingZeros`, `countOneBits`, `reverseBits`, `firstLeadingBit`, `firstTrailingBit`, `extractBits` and `insertBits` again, as it did before these builtins moved to overload sets. The SPIR-V backend panicked on some of them.
