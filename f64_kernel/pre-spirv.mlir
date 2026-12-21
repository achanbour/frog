module attributes {gpu.container_module, spirv.target_env = #spirv.target_env<#spirv.vce<v1.3, [Shader, Int64, Float64], [SPV_KHR_storage_buffer_storage_class]>, #spirv.resource_limits<>>} {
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
    gpu.launch_func  @imp_kernel_kernel::@imp_kernel_kernel blocks in (%5, %c1, %c1) threads in (%c128, %c1, %c1)  args(%3 : index, %arg7 : memref<?xi32>, %arg12 : memref<?xi32>, %arg11 : memref<?xi32>, %arg10 : memref<?xi32>, %arg13 : memref<?xi32>, %arg9 : memref<?xf64>, %arg5 : memref<?xi32>, %arg4 : memref<?xi32>, %arg3 : memref<?xi32>, %arg6 : memref<?xi32>, %arg2 : memref<?xf64>, %arg14 : memref<?xi32>, %arg8 : memref<?xi32>, %arg15 : memref<?xf64>)
    return
  }
  gpu.module @imp_kernel_kernel {
    gpu.func @imp_kernel_kernel(%arg0: index, %arg1: memref<?xi32>, %arg2: memref<?xi32>, %arg3: memref<?xi32>, %arg4: memref<?xi32>, %arg5: memref<?xi32>, %arg6: memref<?xf64>, %arg7: memref<?xi32>, %arg8: memref<?xi32>, %arg9: memref<?xi32>, %arg10: memref<?xi32>, %arg11: memref<?xf64>, %arg12: memref<?xi32>, %arg13: memref<?xi32>, %arg14: memref<?xf64>) kernel attributes {known_block_size = array<i32: 128, 1, 1>} {
      %cst = arith.constant 0.000000e+00 : f64
      %cst_0 = arith.constant -1.000000e+00 : f64
      %c2_i32 = arith.constant 2 : i32
      %c3_i32 = arith.constant 3 : i32
      %c128 = arith.constant 128 : index
      %cst_1 = arith.constant 0.16666666666666666 : f64
      %c8 = arith.constant 8 : index
      %c7 = arith.constant 7 : index
      %cst_2 = arith.constant 0.94693064563528107 : f64
      %c6 = arith.constant 6 : index
      %cst_3 = arith.constant 0.026534677182359287 : f64
      %c5 = arith.constant 5 : index
      %cst_4 = arith.constant 0.94693064563528118 : f64
      %c4 = arith.constant 4 : index
      %cst_5 = arith.constant 0.026534677182359245 : f64
      %c3 = arith.constant 3 : index
      %cst_6 = arith.constant 0.026534677182359141 : f64
      %c2 = arith.constant 2 : index
      %cst_7 = arith.constant 0.026534677182359447 : f64
      %c1 = arith.constant 1 : index
      %cst_8 = arith.constant 0.026534677182359634 : f64
      %c0 = arith.constant 0 : index
      %cst_9 = arith.constant 0.94693064563528151 : f64
      %block_id_x = gpu.block_id  x
      %thread_id_x = gpu.thread_id  x
      %alloca = memref.alloca() : memref<3xf64, 6>
      %alloca_10 = memref.alloca() : memref<3xf64, 6>
      %alloca_11 = memref.alloca() : memref<9xf64, 6>
      memref.store %cst_9, %alloca_11[%c0] : memref<9xf64, 6>
      memref.store %cst_8, %alloca_11[%c1] : memref<9xf64, 6>
      memref.store %cst_7, %alloca_11[%c2] : memref<9xf64, 6>
      memref.store %cst_6, %alloca_11[%c3] : memref<9xf64, 6>
      memref.store %cst_5, %alloca_11[%c4] : memref<9xf64, 6>
      memref.store %cst_4, %alloca_11[%c5] : memref<9xf64, 6>
      memref.store %cst_3, %alloca_11[%c6] : memref<9xf64, 6>
      memref.store %cst_2, %alloca_11[%c7] : memref<9xf64, 6>
      memref.store %cst_3, %alloca_11[%c8] : memref<9xf64, 6>
      %alloca_12 = memref.alloca() : memref<3xf64, 6>
      %alloca_13 = memref.alloca() : memref<3xf64, 6>
      memref.store %cst_3, %alloca_13[%c0] : memref<3xf64, 6>
      memref.store %cst_2, %alloca_13[%c1] : memref<3xf64, 6>
      memref.store %cst_3, %alloca_13[%c2] : memref<3xf64, 6>
      %alloca_14 = memref.alloca() : memref<3xf64, 6>
      memref.store %cst_6, %alloca_14[%c0] : memref<3xf64, 6>
      memref.store %cst_5, %alloca_14[%c1] : memref<3xf64, 6>
      memref.store %cst_4, %alloca_14[%c2] : memref<3xf64, 6>
      %alloca_15 = memref.alloca() : memref<3xf64, 6>
      memref.store %cst_9, %alloca_15[%c0] : memref<3xf64, 6>
      memref.store %cst_8, %alloca_15[%c1] : memref<3xf64, 6>
      memref.store %cst_7, %alloca_15[%c2] : memref<3xf64, 6>
      %alloca_16 = memref.alloca() : memref<3xf64, 6>
      memref.store %cst_1, %alloca_16[%c0] : memref<3xf64, 6>
      memref.store %cst_1, %alloca_16[%c1] : memref<3xf64, 6>
      memref.store %cst_1, %alloca_16[%c2] : memref<3xf64, 6>
      %alloca_17 = memref.alloca() : memref<3xf64, 6>
      %alloca_18 = memref.alloca() : memref<6xf64, 6>
      %alloca_19 = memref.alloca() : memref<3xf64, 6>
      %alloca_20 = memref.alloca() : memref<6xf64, 6>
      %alloca_21 = memref.alloca() : memref<3xf64, 6>
      %0 = arith.muli %block_id_x, %c128 : index
      %1 = arith.addi %0, %thread_id_x : index
      %2 = arith.cmpi ult, %1, %arg0 : index
      scf.if %2 {
        %3 = arith.muli %1, %c3 : index
        %4 = arith.muli %1, %c7 : index
        %5 = arith.addi %4, %c6 : index
        %6 = memref.load %arg1[%5] : memref<?xi32>
        %7 = arith.muli %6, %c3_i32 : i32
        scf.for %arg15 = %c0 to %c3 step %c1 {
          %25 = memref.load %arg2[%1] : memref<?xi32>
          %26 = arith.index_cast %25 : i32 to index
          %27 = memref.load %arg3[%26] : memref<?xi32>
          %28 = arith.index_cast %27 : i32 to index
          %29 = memref.load %arg4[%28] : memref<?xi32>
          %30 = arith.index_cast %7 : i32 to index
          %31 = arith.addi %30, %arg15 : index
          %32 = memref.load %arg5[%31] : memref<?xi32>
          %33 = arith.addi %29, %32 : i32
          %34 = arith.index_cast %33 : i32 to index
          %35 = memref.load %arg6[%34] : memref<?xf64>
          memref.store %35, %alloca_21[%arg15] : memref<3xf64, 6>
        }
        scf.for %arg15 = %c0 to %c3 step %c1 {
          %25 = arith.addi %3, %arg15 : index
          %26 = memref.load %arg7[%25] : memref<?xi32>
          %27 = arith.index_cast %26 : i32 to index
          %28 = memref.load %arg8[%27] : memref<?xi32>
          %29 = arith.index_cast %28 : i32 to index
          %30 = memref.load %arg9[%29] : memref<?xi32>
          %31 = arith.addi %4, %arg15 : index
          %32 = memref.load %arg1[%31] : memref<?xi32>
          %33 = arith.index_cast %32 : i32 to index
          %34 = memref.load %arg10[%33] : memref<?xi32>
          %35 = arith.muli %34, %c2_i32 : i32
          %36 = arith.addi %30, %35 : i32
          scf.for %arg16 = %c0 to %c2 step %c1 {
            %37 = arith.muli %arg15, %c2 : index
            %38 = arith.addi %37, %arg16 : index
            %39 = arith.index_cast %36 : i32 to index
            %40 = arith.addi %39, %arg16 : index
            %41 = memref.load %arg11[%40] : memref<?xf64>
            memref.store %41, %alloca_20[%38] : memref<6xf64, 6>
          }
        }
        scf.for %arg15 = %c0 to %c3 step %c1 {
          %25 = memref.load %arg12[%arg15] : memref<?xi32>
          %26 = arith.index_cast %25 : i32 to index
          %27 = memref.load %alloca_21[%26] : memref<3xf64, 6>
          memref.store %27, %alloca_19[%arg15] : memref<3xf64, 6>
        }
        scf.for %arg15 = %c0 to %c3 step %c1 {
          scf.for %arg16 = %c0 to %c2 step %c1 {
            %25 = arith.muli %arg15, %c2 : index
            %26 = arith.addi %25, %arg16 : index
            %27 = memref.load %arg13[%arg15] : memref<?xi32>
            %28 = arith.muli %27, %c2_i32 : i32
            %29 = arith.index_cast %28 : i32 to index
            %30 = arith.addi %29, %arg16 : index
            %31 = memref.load %alloca_20[%30] : memref<6xf64, 6>
            memref.store %31, %alloca_18[%26] : memref<6xf64, 6>
          }
        }
        %8 = memref.load %alloca_18[%c0] : memref<6xf64, 6>
        %9 = arith.mulf %8, %cst_0 fastmath<fast> : f64
        %10 = memref.load %alloca_18[%c1] : memref<6xf64, 6>
        %11 = arith.mulf %10, %cst_0 fastmath<fast> : f64
        %12 = memref.load %alloca_18[%c2] : memref<6xf64, 6>
        %13 = arith.addf %9, %12 fastmath<fast> : f64
        %14 = memref.load %alloca_18[%c5] : memref<6xf64, 6>
        %15 = arith.addf %11, %14 fastmath<fast> : f64
        %16 = arith.mulf %13, %15 fastmath<fast> : f64
        %17 = memref.load %alloca_18[%c4] : memref<6xf64, 6>
        %18 = arith.addf %9, %17 fastmath<fast> : f64
        %19 = memref.load %alloca_18[%c3] : memref<6xf64, 6>
        %20 = arith.addf %11, %19 fastmath<fast> : f64
        %21 = arith.mulf %18, %20 fastmath<fast> : f64
        %22 = arith.mulf %21, %cst_0 fastmath<fast> : f64
        %23 = arith.addf %16, %22 fastmath<fast> : f64
        %24 = math.absf %23 : f64
        scf.for %arg15 = %c0 to %c3 step %c1 {
          %25 = memref.load %alloca_16[%arg15] : memref<3xf64, 6>
          %26 = arith.mulf %25, %24 fastmath<fast> : f64
          %27 = memref.load %alloca_15[%arg15] : memref<3xf64, 6>
          %28 = memref.load %alloca_19[%c0] : memref<3xf64, 6>
          %29 = arith.mulf %27, %28 fastmath<fast> : f64
          %30 = memref.load %alloca_14[%arg15] : memref<3xf64, 6>
          %31 = memref.load %alloca_19[%c1] : memref<3xf64, 6>
          %32 = arith.mulf %30, %31 fastmath<fast> : f64
          %33 = arith.addf %29, %32 fastmath<fast> : f64
          %34 = memref.load %alloca_13[%arg15] : memref<3xf64, 6>
          %35 = memref.load %alloca_19[%c2] : memref<3xf64, 6>
          %36 = arith.mulf %34, %35 fastmath<fast> : f64
          %37 = arith.addf %33, %36 fastmath<fast> : f64
          %38 = arith.mulf %26, %37 fastmath<fast> : f64
          memref.store %38, %alloca_17[%arg15] : memref<3xf64, 6>
        }
        scf.for %arg15 = %c0 to %c3 step %c1 {
          memref.store %cst, %alloca_12[%arg15] : memref<3xf64, 6>
        }
        scf.for %arg15 = %c0 to %c3 step %c1 {
          %25 = scf.for %arg16 = %c0 to %c3 step %c1 iter_args(%arg17 = %cst) -> (f64) {
            %28 = arith.muli %arg15, %c3 : index
            %29 = arith.addi %28, %arg16 : index
            %30 = memref.load %alloca_11[%29] : memref<9xf64, 6>
            %31 = memref.load %alloca_17[%arg16] : memref<3xf64, 6>
            %32 = arith.mulf %30, %31 fastmath<fast> : f64
            %33 = arith.addf %arg17, %32 fastmath<fast> : f64
            scf.yield %33 : f64
          }
          %26 = memref.load %alloca_12[%arg15] : memref<3xf64, 6>
          %27 = arith.addf %26, %25 fastmath<fast> : f64
          memref.store %27, %alloca_12[%arg15] : memref<3xf64, 6>
        }
        scf.for %arg15 = %c0 to %c3 step %c1 {
          %25 = memref.load %arg12[%arg15] : memref<?xi32>
          %26 = arith.index_cast %25 : i32 to index
          %27 = memref.load %alloca_12[%arg15] : memref<3xf64, 6>
          memref.store %27, %alloca_10[%26] : memref<3xf64, 6>
        }
        scf.for %arg15 = %c0 to %c3 step %c1 {
          %25 = memref.load %alloca_10[%arg15] : memref<3xf64, 6>
          memref.store %25, %alloca[%arg15] : memref<3xf64, 6>
        }
        scf.for %arg15 = %c0 to %c3 step %c1 {
          %25 = memref.load %arg2[%1] : memref<?xi32>
          %26 = arith.index_cast %25 : i32 to index
          %27 = memref.load %arg3[%26] : memref<?xi32>
          %28 = arith.index_cast %27 : i32 to index
          %29 = memref.load %arg4[%28] : memref<?xi32>
          %30 = arith.index_cast %7 : i32 to index
          %31 = arith.addi %30, %arg15 : index
          %32 = memref.load %arg5[%31] : memref<?xi32>
          %33 = arith.addi %29, %32 : i32
          %34 = arith.index_cast %33 : i32 to index
          %35 = memref.load %alloca[%arg15] : memref<3xf64, 6>
          %36 = memref.load %arg14[%34] : memref<?xf64>
          %37 = arith.addf %36, %35 fastmath<fast> : f64
          memref.store %37, %arg14[%34] : memref<?xf64>
        }
      }
      gpu.return
    }
  }
}

