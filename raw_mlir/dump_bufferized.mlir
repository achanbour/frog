module {
  memref.global "private" constant @literal_0 : memref<3xf64> = dense<0.16666666666666666>
  memref.global "private" constant @literal_1 : memref<3xf64> = dense<[0.94693064563528151, 0.026534677182359634, 0.026534677182359447]>
  memref.global "private" constant @literal_2 : memref<3xf64> = dense<[0.026534677182359141, 0.026534677182359245, 0.94693064563528118]>
  memref.global "private" constant @literal_3 : memref<3xf64> = dense<[0.026534677182359287, 0.94693064563528107, 0.026534677182359287]>
  memref.global "private" constant @literal_4 : memref<9xf64> = dense<[0.94693064563528151, 0.026534677182359634, 0.026534677182359447, 0.026534677182359141, 0.026534677182359245, 0.94693064563528118, 0.026534677182359287, 0.94693064563528107, 0.026534677182359287]>
  func.func @imp_kernel(%arg0: memref<?xi64>, %arg1: memref<?xi64>, %arg2: memref<?xf64>, %arg3: memref<?xi32>, %arg4: memref<?xi32>, %arg5: memref<?xi32>, %arg6: memref<?xi32>, %arg7: memref<?xi32>, %arg8: memref<?xi32>, %arg9: memref<?xf64>, %arg10: memref<?xi32>, %arg11: memref<?xi32>, %arg12: memref<?xi32>, %arg13: memref<?xi32>, %arg14: memref<?xi32>, %arg15: memref<?xf64>) attributes {llvm.emit_c_interface} {
    %c4 = arith.constant 4 : index
    %c5 = arith.constant 5 : index
    %c2 = arith.constant 2 : index
    %c6 = arith.constant 6 : index
    %c7 = arith.constant 7 : index
    %cst = arith.constant 0.000000e+00 : f64
    %cst_0 = arith.constant -1.000000e+00 : f64
    %c2_i32 = arith.constant 2 : i32
    %c3_i32 = arith.constant 3 : i32
    %c128 = arith.constant 128 : index
    %c3 = arith.constant 3 : index
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %0 = memref.load %arg0[%c0] : memref<?xi64>
    %1 = memref.load %arg1[%c0] : memref<?xi64>
    %2 = arith.addi %0, %1 : i64
    %3 = arith.index_cast %2 : i64 to index
    %4 = arith.ceildivui %3, %c128 : index
    %5 = arith.maxui %4, %c1 : index
    gpu.launch blocks(%arg16, %arg17, %arg18) in (%arg22 = %5, %arg23 = %c1, %arg24 = %c1) threads(%arg19, %arg20, %arg21) in (%arg25 = %c128, %arg26 = %c1, %arg27 = %c1) {
      %alloca = memref.alloca() : memref<3xf64, 6>
      %alloca_1 = memref.alloca() : memref<3xf64, 6>
      %6 = memref.get_global @literal_4 : memref<9xf64>
      %alloca_2 = memref.alloca() : memref<3xf64, 6>
      %alloca_3 = memref.alloca() : memref<3xf64, 6>
      %7 = memref.get_global @literal_3 : memref<3xf64>
      %8 = memref.get_global @literal_2 : memref<3xf64>
      %9 = memref.get_global @literal_1 : memref<3xf64>
      %10 = memref.get_global @literal_0 : memref<3xf64>
      %alloca_4 = memref.alloca() : memref<6xf64, 6>
      %alloca_5 = memref.alloca() : memref<3xf64, 6>
      %alloca_6 = memref.alloca() : memref<6xf64, 6>
      %alloca_7 = memref.alloca() : memref<3xf64, 6>
      %11 = arith.muli %arg16, %c128 : index
      %12 = arith.addi %11, %arg19 : index
      %13 = arith.cmpi ult, %12, %3 : index
      scf.if %13 {
        %14 = arith.muli %12, %c3 : index
        %15 = arith.muli %12, %c7 : index
        %16 = arith.addi %15, %c6 : index
        %17 = memref.load %arg7[%16] : memref<?xi32>
        %18 = arith.muli %17, %c3_i32 : i32
        %19 = arith.index_cast %18 : i32 to index
        %reinterpret_cast = memref.reinterpret_cast %arg13 to offset: [%19], sizes: [3], strides: [1] : memref<?xi32> to memref<3xi32, strided<[1], offset: ?>>
        %reinterpret_cast_8 = memref.reinterpret_cast %alloca_7 to offset: [%c0], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %37 = memref.load %reinterpret_cast[%arg28] : memref<3xi32, strided<[1], offset: ?>>
          %38 = memref.load %arg12[%12] : memref<?xi32>
          %39 = arith.index_cast %38 : i32 to index
          %40 = memref.load %arg11[%39] : memref<?xi32>
          %41 = arith.index_cast %40 : i32 to index
          %42 = memref.load %arg10[%41] : memref<?xi32>
          %43 = arith.addi %42, %37 : i32
          %44 = arith.index_cast %43 : i32 to index
          %45 = memref.load %arg9[%44] : memref<?xf64>
          memref.store %45, %reinterpret_cast_8[%arg28] : memref<3xf64, strided<[1], offset: ?>, 6>
        }
        memref.copy %reinterpret_cast_8, %reinterpret_cast_8 : memref<3xf64, strided<[1], offset: ?>, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        %reinterpret_cast_9 = memref.reinterpret_cast %arg5 to offset: [%14], sizes: [3], strides: [1] : memref<?xi32> to memref<3xi32, strided<[1], offset: ?>>
        %reinterpret_cast_10 = memref.reinterpret_cast %arg7 to offset: [%15], sizes: [3], strides: [1] : memref<?xi32> to memref<3xi32, strided<[1], offset: ?>>
        %reinterpret_cast_11 = memref.reinterpret_cast %alloca_6 to offset: [%c0], sizes: [3, 2], strides: [2, 1] : memref<6xf64, 6> to memref<3x2xf64, strided<[2, 1], offset: ?>, 6>
        scf.for %arg28 = %c0 to %c3 step %c1 {
          scf.for %arg29 = %c0 to %c2 step %c1 {
            %37 = memref.load %reinterpret_cast_9[%arg28] : memref<3xi32, strided<[1], offset: ?>>
            %38 = memref.load %reinterpret_cast_10[%arg28] : memref<3xi32, strided<[1], offset: ?>>
            %39 = arith.index_cast %37 : i32 to index
            %40 = memref.load %arg4[%39] : memref<?xi32>
            %41 = arith.index_cast %40 : i32 to index
            %42 = memref.load %arg3[%41] : memref<?xi32>
            %43 = arith.index_cast %38 : i32 to index
            %44 = memref.load %arg6[%43] : memref<?xi32>
            %45 = arith.muli %44, %c2_i32 : i32
            %46 = arith.addi %42, %45 : i32
            %47 = arith.index_cast %46 : i32 to index
            %48 = arith.addi %47, %arg29 : index
            %49 = memref.load %arg2[%48] : memref<?xf64>
            memref.store %49, %reinterpret_cast_11[%arg28, %arg29] : memref<3x2xf64, strided<[2, 1], offset: ?>, 6>
          }
        }
        memref.copy %reinterpret_cast_11, %reinterpret_cast_11 : memref<3x2xf64, strided<[2, 1], offset: ?>, 6> to memref<3x2xf64, strided<[2, 1], offset: ?>, 6>
        %reinterpret_cast_12 = memref.reinterpret_cast %arg14 to offset: [%c0], sizes: [3], strides: [1] : memref<?xi32> to memref<3xi32, strided<[1], offset: ?>>
        %reinterpret_cast_13 = memref.reinterpret_cast %alloca_5 to offset: [%c0], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %37 = memref.load %reinterpret_cast_12[%arg28] : memref<3xi32, strided<[1], offset: ?>>
          %38 = arith.index_cast %37 : i32 to index
          %39 = memref.load %alloca_7[%38] : memref<3xf64, 6>
          memref.store %39, %reinterpret_cast_13[%arg28] : memref<3xf64, strided<[1], offset: ?>, 6>
        }
        memref.copy %reinterpret_cast_13, %reinterpret_cast_13 : memref<3xf64, strided<[1], offset: ?>, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        %reinterpret_cast_14 = memref.reinterpret_cast %arg8 to offset: [%c0], sizes: [3], strides: [1] : memref<?xi32> to memref<3xi32, strided<[1], offset: ?>>
        %reinterpret_cast_15 = memref.reinterpret_cast %alloca_4 to offset: [%c0], sizes: [3, 2], strides: [2, 1] : memref<6xf64, 6> to memref<3x2xf64, strided<[2, 1], offset: ?>, 6>
        scf.for %arg28 = %c0 to %c3 step %c1 {
          scf.for %arg29 = %c0 to %c2 step %c1 {
            %37 = memref.load %reinterpret_cast_14[%arg28] : memref<3xi32, strided<[1], offset: ?>>
            %38 = arith.muli %37, %c2_i32 : i32
            %39 = arith.index_cast %38 : i32 to index
            %40 = arith.addi %39, %arg29 : index
            %41 = memref.load %alloca_6[%40] : memref<6xf64, 6>
            memref.store %41, %reinterpret_cast_15[%arg28, %arg29] : memref<3x2xf64, strided<[2, 1], offset: ?>, 6>
          }
        }
        memref.copy %reinterpret_cast_15, %reinterpret_cast_15 : memref<3x2xf64, strided<[2, 1], offset: ?>, 6> to memref<3x2xf64, strided<[2, 1], offset: ?>, 6>
        %20 = memref.load %alloca_4[%c0] : memref<6xf64, 6>
        %21 = arith.mulf %20, %cst_0 fastmath<fast> : f64
        %22 = memref.load %alloca_4[%c1] : memref<6xf64, 6>
        %23 = arith.mulf %22, %cst_0 fastmath<fast> : f64
        %24 = memref.load %alloca_4[%c2] : memref<6xf64, 6>
        %25 = arith.addf %21, %24 fastmath<fast> : f64
        %26 = memref.load %alloca_4[%c5] : memref<6xf64, 6>
        %27 = arith.addf %23, %26 fastmath<fast> : f64
        %28 = arith.mulf %25, %27 fastmath<fast> : f64
        %29 = memref.load %alloca_4[%c4] : memref<6xf64, 6>
        %30 = arith.addf %21, %29 fastmath<fast> : f64
        %31 = memref.load %alloca_4[%c3] : memref<6xf64, 6>
        %32 = arith.addf %23, %31 fastmath<fast> : f64
        %33 = arith.mulf %30, %32 fastmath<fast> : f64
        %34 = arith.mulf %33, %cst_0 fastmath<fast> : f64
        %35 = arith.addf %28, %34 fastmath<fast> : f64
        %36 = math.absf %35 : f64
        %reinterpret_cast_16 = memref.reinterpret_cast %10 to offset: [%c0], sizes: [3], strides: [1] : memref<3xf64> to memref<3xf64, strided<[1], offset: ?>>
        %reinterpret_cast_17 = memref.reinterpret_cast %9 to offset: [%c0], sizes: [3], strides: [1] : memref<3xf64> to memref<3xf64, strided<[1], offset: ?>>
        %reinterpret_cast_18 = memref.reinterpret_cast %8 to offset: [%c0], sizes: [3], strides: [1] : memref<3xf64> to memref<3xf64, strided<[1], offset: ?>>
        %reinterpret_cast_19 = memref.reinterpret_cast %7 to offset: [%c0], sizes: [3], strides: [1] : memref<3xf64> to memref<3xf64, strided<[1], offset: ?>>
        %reinterpret_cast_20 = memref.reinterpret_cast %alloca_3 to offset: [%c0], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %37 = memref.load %reinterpret_cast_16[%arg28] : memref<3xf64, strided<[1], offset: ?>>
          %38 = memref.load %reinterpret_cast_17[%arg28] : memref<3xf64, strided<[1], offset: ?>>
          %39 = memref.load %reinterpret_cast_18[%arg28] : memref<3xf64, strided<[1], offset: ?>>
          %40 = memref.load %reinterpret_cast_19[%arg28] : memref<3xf64, strided<[1], offset: ?>>
          %41 = arith.mulf %37, %36 fastmath<fast> : f64
          %42 = memref.load %alloca_5[%c0] : memref<3xf64, 6>
          %43 = arith.mulf %38, %42 fastmath<fast> : f64
          %44 = memref.load %alloca_5[%c1] : memref<3xf64, 6>
          %45 = arith.mulf %39, %44 fastmath<fast> : f64
          %46 = arith.addf %43, %45 fastmath<fast> : f64
          %47 = memref.load %alloca_5[%c2] : memref<3xf64, 6>
          %48 = arith.mulf %40, %47 fastmath<fast> : f64
          %49 = arith.addf %46, %48 fastmath<fast> : f64
          %50 = arith.mulf %41, %49 fastmath<fast> : f64
          memref.store %50, %reinterpret_cast_20[%arg28] : memref<3xf64, strided<[1], offset: ?>, 6>
        }
        memref.copy %reinterpret_cast_20, %reinterpret_cast_20 : memref<3xf64, strided<[1], offset: ?>, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        %reinterpret_cast_21 = memref.reinterpret_cast %alloca_2 to offset: [%c0], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        scf.for %arg28 = %c0 to %c3 step %c1 {
          memref.store %cst, %reinterpret_cast_21[%arg28] : memref<3xf64, strided<[1], offset: ?>, 6>
        }
        memref.copy %reinterpret_cast_21, %reinterpret_cast_21 : memref<3xf64, strided<[1], offset: ?>, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        %reinterpret_cast_22 = memref.reinterpret_cast %alloca_2 to offset: [%c0], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %37 = memref.load %reinterpret_cast_22[%arg28] : memref<3xf64, strided<[1], offset: ?>, 6>
          %38 = scf.for %arg29 = %c0 to %c3 step %c1 iter_args(%arg30 = %cst) -> (f64) {
            %40 = arith.muli %arg28, %c3 : index
            %41 = arith.addi %40, %arg29 : index
            %42 = memref.load %6[%41] : memref<9xf64>
            %43 = memref.load %alloca_3[%arg29] : memref<3xf64, 6>
            %44 = arith.mulf %42, %43 fastmath<fast> : f64
            %45 = arith.addf %arg30, %44 fastmath<fast> : f64
            scf.yield %45 : f64
          }
          %39 = arith.addf %37, %38 fastmath<fast> : f64
          memref.store %39, %reinterpret_cast_22[%arg28] : memref<3xf64, strided<[1], offset: ?>, 6>
        }
        memref.copy %reinterpret_cast_22, %reinterpret_cast_22 : memref<3xf64, strided<[1], offset: ?>, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %37 = memref.load %arg14[%arg28] : memref<?xi32>
          %38 = arith.index_cast %37 : i32 to index
          %39 = memref.load %alloca_2[%arg28] : memref<3xf64, 6>
          memref.store %39, %alloca_1[%38] : memref<3xf64, 6>
        }
        %reinterpret_cast_23 = memref.reinterpret_cast %alloca_1 to offset: [%c0], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        %reinterpret_cast_24 = memref.reinterpret_cast %alloca to offset: [%c0], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %37 = memref.load %reinterpret_cast_23[%arg28] : memref<3xf64, strided<[1], offset: ?>, 6>
          memref.store %37, %reinterpret_cast_24[%arg28] : memref<3xf64, strided<[1], offset: ?>, 6>
        }
        memref.copy %reinterpret_cast_24, %reinterpret_cast_24 : memref<3xf64, strided<[1], offset: ?>, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %37 = memref.load %arg12[%12] : memref<?xi32>
          %38 = arith.index_cast %37 : i32 to index
          %39 = memref.load %arg11[%38] : memref<?xi32>
          %40 = arith.index_cast %39 : i32 to index
          %41 = memref.load %arg10[%40] : memref<?xi32>
          %42 = arith.index_cast %18 : i32 to index
          %43 = arith.addi %42, %arg28 : index
          %44 = memref.load %arg13[%43] : memref<?xi32>
          %45 = arith.addi %41, %44 : i32
          %46 = arith.index_cast %45 : i32 to index
          %47 = memref.load %alloca[%arg28] : memref<3xf64, 6>
          %48 = memref.atomic_rmw addf %47, %arg15[%46] : (f64, memref<?xf64>) -> f64
        }
      }
      gpu.terminator
    }
    return
  }
}

