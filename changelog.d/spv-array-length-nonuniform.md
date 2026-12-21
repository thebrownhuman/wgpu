+++
category = "bug-fixes"
area = "naga"
+++

Decorate the access chain used by `arrayLength` on a binding array element `NonUniform` in SPIR-V output when the binding array index is non-uniform. Drivers could otherwise return one element's length for every invocation.
