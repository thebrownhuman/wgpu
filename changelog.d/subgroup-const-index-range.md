+++
category = "bug-fixes"
area = "naga"
+++

The WGSL frontend rejects a const-expression invocation index that is out of range for `subgroupBroadcast`, `subgroupShuffle`, `subgroupShuffleDown`, `subgroupShuffleUp`, `subgroupShuffleXor` (128 or more) and `quadBroadcast` (4 or more), as the WGSL spec requires.
