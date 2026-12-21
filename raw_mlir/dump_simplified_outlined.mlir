module attributes {gpu.container_module} {
  memref.global "private" constant @literal_0 : memref<3xf64> = dense<0.16666666666666666>
  memref.global "private" constant @literal_1 : memref<3xf64> = dense<[0.94693064563528151, 0.026534677182359634, 0.026534677182359447]>
  memref.global "private" constant @literal_2 : memref<3xf64> = dense<[0.026534677182359141, 0.026534677182359245, 0.94693064563528118]>
  memref.global "private" constant @literal_3 : memref<3xf64> = dense<[0.026534677182359287, 0.94693064563528107, 0.026534677182359287]>
  memref.global "private" constant @literal_4 : memref<9xf64> = dense<[0.94693064563528151, 0.026534677182359634, 0.026534677182359447, 0.026534677182359141, 0.026534677182359245, 0.94693064563528118, 0.026534677182359287, 0.94693064563528107, 0.026534677182359287]>
  func.func @imp_kernel(%arg0: memref<?xi64>, %arg1: memref<?xi64>, %arg2: memref<?xf64>, %arg3: memref<?xi32>, %arg4: memref<?xi32>, %arg5: memref<?xi32>, %arg6: memref<?xi32>, %arg7: memref<?xi32>, %arg8: memref<?xi32>, %arg9: memref<?xf64>, %arg10: memref<?xi32>, %arg11: memref<?xi32>, %arg12: memref<?xi32>, %arg13: memref<?xi32>, %arg14: memref<?xi32>, %arg15: memref<?xf64>) attributes {llvm.emit_c_interface} {
    %c128 = arith.constant 128 : index
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %0 = memref.load %arg0[%c0] : memref<?xi64>
    %1 = memref.load %arg1[%c0] : memref<?xi64>
    %2 = arith.addi %0, %1 : i64
    %3 = arith.index_cast %2 : i64 to index
    %4 = arith.ceildivui %3, %c128 : index
    %5 = arith.maxui %4, %c1 : index
    gpu.launch_func  @imp_kernel_kernel::@imp_kernel_kernel blocks in (%5, %c1, %c1) threads in (%c128, %c1, %c1)  args(%3 : index, %arg7 : memref<?xi32>, %arg13 : memref<?xi32>, %arg12 : memref<?xi32>, %arg11 : memref<?xi32>, %arg10 : memref<?xi32>, %arg9 : memref<?xf64>, %arg5 : memref<?xi32>, %arg4 : memref<?xi32>, %arg3 : memref<?xi32>, %arg6 : memref<?xi32>, %arg2 : memref<?xf64>, %arg14 : memref<?xi32>, %arg8 : memref<?xi32>, %arg15 : memref<?xf64>)
    return
  }
  gpu.module @imp_kernel_kernel {
    gpu.func @imp_kernel_kernel(%arg0: index, %arg1: memref<?xi32>, %arg2: memref<?xi32>, %arg3: memref<?xi32>, %arg4: memref<?xi32>, %arg5: memref<?xi32>, %arg6: memref<?xf64>, %arg7: memref<?xi32>, %arg8: memref<?xi32>, %arg9: memref<?xi32>, %arg10: memref<?xi32>, %arg11: memref<?xf64>, %arg12: memref<?xi32>, %arg13: memref<?xi32>, %arg14: memref<?xf64>) kernel attributes {known_block_size = array<i32: 128, 1, 1>} {
      %cst = arith.constant 0.000000e+00 : f64
      %c4 = arith.constant 4 : index
      %c5 = arith.constant 5 : index
      %cst_0 = arith.constant -1.000000e+00 : f64
      %c2 = arith.constant 2 : index
      %c2_i32 = arith.constant 2 : i32
      %c1 = arith.constant 1 : index
      %c0 = arith.constant 0 : index
      %c3_i32 = arith.constant 3 : i32
      %c6 = arith.constant 6 : index
      %c7 = arith.constant 7 : index
      %c3 = arith.constant 3 : index
      %c128 = arith.constant 128 : index
      %block_id_x = gpu.block_id  x
      %thread_id_x = gpu.thread_id  x
      %alloca = memref.alloca() : memref<3xf64, 6>
      %alloca_1 = memref.alloca() : memref<3xf64, 6>
      %0 = memref.get_global @literal_4 : memref<9xf64>
      %alloca_2 = memref.alloca() : memref<3xf64, 6>
      %alloca_3 = memref.alloca() : memref<3xf64, 6>
      %1 = memref.get_global @literal_3 : memref<3xf64>
      %2 = memref.get_global @literal_2 : memref<3xf64>
      %3 = memref.get_global @literal_1 : memref<3xf64>
      %4 = memref.get_global @literal_0 : memref<3xf64>
      %alloca_4 = memref.alloca() : memref<6xf64, 6>
      %alloca_5 = memref.alloca() : memref<3xf64, 6>
      %alloca_6 = memref.alloca() : memref<6xf64, 6>
      %alloca_7 = memref.alloca() : memref<3xf64, 6>
      %5 = arith.muli %block_id_x, %c128 : index
      %6 = arith.addi %5, %thread_id_x : index
      %7 = arith.cmpi ult, %6, %arg0 : index
      scf.if %7 {
        %8 = arith.muli %6, %c3 : index
        %9 = arith.muli %6, %c7 : index
        %10 = arith.addi %9, %c6 : index
        %11 = memref.load %arg1[%10] : memref<?xi32>
        %12 = arith.muli %11, %c3_i32 : i32
        %13 = arith.index_cast %12 : i32 to index
        %reinterpret_cast = memref.reinterpret_cast %arg2 to offset: [%13], sizes: [3], strides: [1] : memref<?xi32> to memref<3xi32, strided<[1], offset: ?>>
        %reinterpret_cast_8 = memref.reinterpret_cast %alloca_7 to offset: [0], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1]>, 6>
        scf.for %arg15 = %c0 to %c3 step %c1 {
          %31 = memref.load %reinterpret_cast[%arg15] : memref<3xi32, strided<[1], offset: ?>>
          %32 = memref.load %arg3[%6] : memref<?xi32>
          %33 = arith.index_cast %32 : i32 to index
          %34 = memref.load %arg4[%33] : memref<?xi32>
          %35 = arith.index_cast %34 : i32 to index
          %36 = memref.load %arg5[%35] : memref<?xi32>
          %37 = arith.addi %36, %31 : i32
          %38 = arith.index_cast %37 : i32 to index
          %39 = memref.load %arg6[%38] : memref<?xf64>
          memref.store %39, %reinterpret_cast_8[%arg15] : memref<3xf64, strided<[1]>, 6>
        }
        %reinterpret_cast_9 = memref.reinterpret_cast %arg7 to offset: [%8], sizes: [3], strides: [1] : memref<?xi32> to memref<3xi32, strided<[1], offset: ?>>
        %reinterpret_cast_10 = memref.reinterpret_cast %arg1 to offset: [%9], sizes: [3], strides: [1] : memref<?xi32> to memref<3xi32, strided<[1], offset: ?>>
        %reinterpret_cast_11 = memref.reinterpret_cast %alloca_6 to offset: [0], sizes: [3, 2], strides: [2, 1] : memref<6xf64, 6> to memref<3x2xf64, strided<[2, 1]>, 6>
        scf.for %arg15 = %c0 to %c3 step %c1 {
          scf.for %arg16 = %c0 to %c2 step %c1 {
            %31 = memref.load %reinterpret_cast_9[%arg15] : memref<3xi32, strided<[1], offset: ?>>
            %32 = memref.load %reinterpret_cast_10[%arg15] : memref<3xi32, strided<[1], offset: ?>>
            %33 = arith.index_cast %31 : i32 to index
            %34 = memref.load %arg8[%33] : memref<?xi32>
            %35 = arith.index_cast %34 : i32 to index
            %36 = memref.load %arg9[%35] : memref<?xi32>
            %37 = arith.index_cast %32 : i32 to index
            %38 = memref.load %arg10[%37] : memref<?xi32>
            %39 = arith.muli %38, %c2_i32 : i32
            %40 = arith.addi %36, %39 : i32
            %41 = arith.index_cast %40 : i32 to index
            %42 = arith.addi %41, %arg16 : index
            %43 = memref.load %arg11[%42] : memref<?xf64>
            memref.store %43, %reinterpret_cast_11[%arg15, %arg16] : memref<3x2xf64, strided<[2, 1]>, 6>
          }
        }
        %reinterpret_cast_12 = memref.reinterpret_cast %arg12 to offset: [0], sizes: [3], strides: [1] : memref<?xi32> to memref<3xi32, strided<[1]>>
        %reinterpret_cast_13 = memref.reinterpret_cast %alloca_5 to offset: [0], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1]>, 6>
        scf.for %arg15 = %c0 to %c3 step %c1 {
          %31 = memref.load %reinterpret_cast_12[%arg15] : memref<3xi32, strided<[1]>>
          %32 = arith.index_cast %31 : i32 to index
          %33 = memref.load %alloca_7[%32] : memref<3xf64, 6>
          memref.store %33, %reinterpret_cast_13[%arg15] : memref<3xf64, strided<[1]>, 6>
        }
        %reinterpret_cast_14 = memref.reinterpret_cast %arg13 to offset: [0], sizes: [3], strides: [1] : memref<?xi32> to memref<3xi32, strided<[1]>>
        %reinterpret_cast_15 = memref.reinterpret_cast %alloca_4 to offset: [0], sizes: [3, 2], strides: [2, 1] : memref<6xf64, 6> to memref<3x2xf64, strided<[2, 1]>, 6>
        scf.for %arg15 = %c0 to %c3 step %c1 {
          scf.for %arg16 = %c0 to %c2 step %c1 {
            %31 = memref.load %reinterpret_cast_14[%arg15] : memref<3xi32, strided<[1]>>
            %32 = arith.muli %31, %c2_i32 : i32
            %33 = arith.index_cast %32 : i32 to index
            %34 = arith.addi %33, %arg16 : index
            %35 = memref.load %alloca_6[%34] : memref<6xf64, 6>
            memref.store %35, %reinterpret_cast_15[%arg15, %arg16] : memref<3x2xf64, strided<[2, 1]>, 6>
          }
        }
        %14 = memref.load %alloca_4[%c0] : memref<6xf64, 6>
        %15 = arith.mulf %14, %cst_0 fastmath<fast> : f64
        %16 = memref.load %alloca_4[%c1] : memref<6xf64, 6>
        %17 = arith.mulf %16, %cst_0 fastmath<fast> : f64
        %18 = memref.load %alloca_4[%c2] : memref<6xf64, 6>
        %19 = arith.addf %15, %18 fastmath<fast> : f64
        %20 = memref.load %alloca_4[%c5] : memref<6xf64, 6>
        %21 = arith.addf %17, %20 fastmath<fast> : f64
        %22 = arith.mulf %19, %21 fastmath<fast> : f64
        %23 = memref.load %alloca_4[%c4] : memref<6xf64, 6>
        %24 = arith.addf %15, %23 fastmath<fast> : f64
        %25 = memref.load %alloca_4[%c3] : memref<6xf64, 6>
        %26 = arith.addf %17, %25 fastmath<fast> : f64
        %27 = arith.mulf %24, %26 fastmath<fast> : f64
        %28 = arith.mulf %27, %cst_0 fastmath<fast> : f64
        %29 = arith.addf %22, %28 fastmath<fast> : f64
        %30 = math.absf %29 : f64
        %reinterpret_cast_16 = memref.reinterpret_cast %4 to offset: [0], sizes: [3], strides: [1] : memref<3xf64> to memref<3xf64, strided<[1]>>
        %reinterpret_cast_17 = memref.reinterpret_cast %3 to offset: [0], sizes: [3], strides: [1] : memref<3xf64> to memref<3xf64, strided<[1]>>
        %reinterpret_cast_18 = memref.reinterpret_cast %2 to offset: [0], sizes: [3], strides: [1] : memref<3xf64> to memref<3xf64, strided<[1]>>
        %reinterpret_cast_19 = memref.reinterpret_cast %1 to offset: [0], sizes: [3], strides: [1] : memref<3xf64> to memref<3xf64, strided<[1]>>
        %reinterpret_cast_20 = memref.reinterpret_cast %alloca_3 to offset: [0], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1]>, 6>
        scf.for %arg15 = %c0 to %c3 step %c1 {
          %31 = memref.load %reinterpret_cast_16[%arg15] : memref<3xf64, strided<[1]>>
          %32 = memref.load %reinterpret_cast_17[%arg15] : memref<3xf64, strided<[1]>>
          %33 = memref.load %reinterpret_cast_18[%arg15] : memref<3xf64, strided<[1]>>
          %34 = memref.load %reinterpret_cast_19[%arg15] : memref<3xf64, strided<[1]>>
          %35 = arith.mulf %31, %30 fastmath<fast> : f64
          %36 = memref.load %alloca_5[%c0] : memref<3xf64, 6>
          %37 = arith.mulf %32, %36 fastmath<fast> : f64
          %38 = memref.load %alloca_5[%c1] : memref<3xf64, 6>
          %39 = arith.mulf %33, %38 fastmath<fast> : f64
          %40 = arith.addf %37, %39 fastmath<fast> : f64
          %41 = memref.load %alloca_5[%c2] : memref<3xf64, 6>
          %42 = arith.mulf %34, %41 fastmath<fast> : f64
          %43 = arith.addf %40, %42 fastmath<fast> : f64
          %44 = arith.mulf %35, %43 fastmath<fast> : f64
          memref.store %44, %reinterpret_cast_20[%arg15] : memref<3xf64, strided<[1]>, 6>
        }
        %reinterpret_cast_21 = memref.reinterpret_cast %alloca_2 to offset: [0], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1]>, 6>
        scf.for %arg15 = %c0 to %c3 step %c1 {
          memref.store %cst, %reinterpret_cast_21[%arg15] : memref<3xf64, strided<[1]>, 6>
        }
        scf.for %arg15 = %c0 to %c3 step %c1 {
          %31 = memref.load %reinterpret_cast_21[%arg15] : memref<3xf64, strided<[1]>, 6>
          %32 = scf.for %arg16 = %c0 to %c3 step %c1 iter_args(%arg17 = %cst) -> (f64) {
            %34 = arith.muli %arg15, %c3 : index
            %35 = arith.addi %34, %arg16 : index
            %36 = memref.load %0[%35] : memref<9xf64>
            %37 = memref.load %alloca_3[%arg16] : memref<3xf64, 6>
            %38 = arith.mulf %36, %37 fastmath<fast> : f64
            %39 = arith.addf %arg17, %38 fastmath<fast> : f64
            scf.yield %39 : f64
          }
          %33 = arith.addf %31, %32 fastmath<fast> : f64
          memref.store %33, %reinterpret_cast_21[%arg15] : memref<3xf64, strided<[1]>, 6>
        }
        scf.for %arg15 = %c0 to %c3 step %c1 {
          %31 = memref.load %arg12[%arg15] : memref<?xi32>
          %32 = arith.index_cast %31 : i32 to index
          %33 = memref.load %alloca_2[%arg15] : memref<3xf64, 6>
          memref.store %33, %alloca_1[%32] : memref<3xf64, 6>
        }
        %reinterpret_cast_22 = memref.reinterpret_cast %alloca_1 to offset: [0], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1]>, 6>
        %reinterpret_cast_23 = memref.reinterpret_cast %alloca to offset: [0], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1]>, 6>
        scf.for %arg15 = %c0 to %c3 step %c1 {
          %31 = memref.load %reinterpret_cast_22[%arg15] : memref<3xf64, strided<[1]>, 6>
          memref.store %31, %reinterpret_cast_23[%arg15] : memref<3xf64, strided<[1]>, 6>
        }
        scf.for %arg15 = %c0 to %c3 step %c1 {
          %31 = memref.load %arg3[%6] : memref<?xi32>
          %32 = arith.index_cast %31 : i32 to index
          %33 = memref.load %arg4[%32] : memref<?xi32>
          %34 = arith.index_cast %33 : i32 to index
          %35 = memref.load %arg5[%34] : memref<?xi32>
          %36 = arith.addi %13, %arg15 : index
          %37 = memref.load %arg2[%36] : memref<?xi32>
          %38 = arith.addi %35, %37 : i32
          %39 = arith.index_cast %38 : i32 to index
          %40 = memref.load %alloca[%arg15] : memref<3xf64, 6>
          %41 = memref.atomic_rmw addf %40, %arg14[%39] : (f64, memref<?xf64>) -> f64
        }
      }
      gpu.return
    }
    memref.global "private" constant @literal_4 : memref<9xf64> = dense<[0.94693064563528151, 0.026534677182359634, 0.026534677182359447, 0.026534677182359141, 0.026534677182359245, 0.94693064563528118, 0.026534677182359287, 0.94693064563528107, 0.026534677182359287]>
    memref.global "private" constant @literal_3 : memref<3xf64> = dense<[0.026534677182359287, 0.94693064563528107, 0.026534677182359287]>
    memref.global "private" constant @literal_2 : memref<3xf64> = dense<[0.026534677182359141, 0.026534677182359245, 0.94693064563528118]>
    memref.global "private" constant @literal_1 : memref<3xf64> = dense<[0.94693064563528151, 0.026534677182359634, 0.026534677182359447]>
    memref.global "private" constant @literal_0 : memref<3xf64> = dense<0.16666666666666666>
  }
}

