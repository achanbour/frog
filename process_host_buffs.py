from pathlib import Path
import numpy as np

d_source = Path("host_buffs")

d_end = Path("device_buffs")
d_end.mkdir(exist_ok=True)

# Load the 16 host buffers
host_arrs = []
for i in range(16):
    arr = np.load(d_source / f"arg{i}.bin.npy")
    host_arrs.append(arr)

# NOTE: argument k in the GPU kernel doesn't correpond to buffer k (i.e., k-th argument of the host function)
# The re-ordering happens during gpu kernel outlining, when the gpu module is created in the MLIR script
# see `pre-spir.mlir` for the mapping.
"""
gpu.launch_func order

args(%3 : index,              0
    %arg7 : memref<?xi32>,    1
    %arg12 : memref<?xi32>,   2
    %arg11 : memref<?xi32>,   3
    %arg10 : memref<?xi32>,   4
    %arg13 : memref<?xi32>,   5
    %arg9 : memref<?xf32>,    6
    %arg5 : memref<?xi32>,    7
    %arg4 : memref<?xi32>,    8
    %arg3 : memref<?xi32>,    9
    %arg6 : memref<?xi32>,    10
    %arg2 : memref<?xf32>,    11
    %arg14 : memref<?xi32>,   12
    %arg8 : memref<?xi32>,    13
    %arg15 : memref<?xf32>).  14
"""
mapping = [[0, 1], 7, 12, 11, 10, 13, 9, 5, 4, 3, 6, 2, 14, 8, 15]

arr_0 = host_arrs[0] + host_arrs[1]
arr_0.tofile(d_end/f"buf{0}.bin")

# Produce over the 15 device buffers
for k in range(1, 15):
    arr = host_arrs[mapping[k]]
    if host_arrs[mapping[k]].dtype == np.float64:
        # Convert to fp32
        arr = arr.astype(np.float32)
    arr.tofile(d_end/f"buf{k}.bin")