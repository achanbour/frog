module {
  func.func @imp_kernel(%arg0: memref<?xi64>, %arg1: memref<?xi64>, %arg2: memref<?xf64>, %arg3: memref<?xi32>, %arg4: memref<?xi32>, %arg5: memref<?xi32>, %arg6: memref<?xi32>, %arg7: memref<?xi32>, %arg8: memref<?xi32>, %arg9: memref<?xf64>, %arg10: memref<?xi32>, %arg11: memref<?xi32>, %arg12: memref<?xi32>, %arg13: memref<?xi32>, %arg14: memref<?xi32>, %arg15: memref<?xf64>) attributes {llvm.emit_c_interface} {
    %c8 = arith.constant 8 : index
    %c7 = arith.constant 7 : index
    %c6 = arith.constant 6 : index
    %c5 = arith.constant 5 : index
    %c4 = arith.constant 4 : index
    %cst = arith.constant 0.000000e+00 : f64
    %cst_0 = arith.constant 0.94693064563528107 : f64
    %cst_1 = arith.constant 0.026534677182359287 : f64
    %cst_2 = arith.constant 0.94693064563528118 : f64
    %cst_3 = arith.constant 0.026534677182359245 : f64
    %cst_4 = arith.constant 0.026534677182359141 : f64
    %cst_5 = arith.constant 0.026534677182359447 : f64
    %cst_6 = arith.constant 0.026534677182359634 : f64
    %cst_7 = arith.constant 0.94693064563528151 : f64
    %cst_8 = arith.constant 0.16666666666666666 : f64
    %c4_i32 = arith.constant 4 : i32
    %c5_i32 = arith.constant 5 : i32
    %c1_i32 = arith.constant 1 : i32
    %cst_9 = arith.constant -1.000000e+00 : f64
    %c2_i32 = arith.constant 2 : i32
    %c6_i32 = arith.constant 6 : i32
    %c0_i32 = arith.constant 0 : i32
    %c7_i32 = arith.constant 7 : i32
    %c3_i32 = arith.constant 3 : i32
    %c128 = arith.constant 128 : index
    %c3 = arith.constant 3 : index
    %c1 = arith.constant 1 : index
    %c2 = arith.constant 2 : index
    %c0 = arith.constant 0 : index
    scf.for %arg16 = %c0 to %c2 step %c1 {
    }
    scf.for %arg16 = %c0 to %c3 step %c1 {
    }
    scf.for %arg16 = %c0 to %c3 step %c1 {
    }
    scf.for %arg16 = %c0 to %c2 step %c1 {
    }
    scf.for %arg16 = %c0 to %c3 step %c1 {
    }
    scf.for %arg16 = %c0 to %c3 step %c1 {
    }
    scf.for %arg16 = %c0 to %c3 step %c1 {
    }
    %0 = memref.load %arg0[%c0] : memref<?xi64>
    %1 = memref.load %arg1[%c0] : memref<?xi64>
    %2 = arith.addi %0, %1 : i64
    %3 = arith.index_cast %2 : i64 to index
    %4 = arith.ceildivui %3, %c128 : index
    %5 = arith.maxui %4, %c1 : index
    gpu.launch blocks(%arg16, %arg17, %arg18) in (%arg22 = %5, %arg23 = %c1, %arg24 = %c1) threads(%arg19, %arg20, %arg21) in (%arg25 = %c128, %arg26 = %c1, %arg27 = %c1) {
      %alloca = memref.alloca() : memref<3xf64, 6>
      %alloca_10 = memref.alloca() : memref<3xf64, 6>
      %alloca_11 = memref.alloca() : memref<9xf64, 6>
      memref.store %cst_7, %alloca_11[%c0] : memref<9xf64, 6>
      memref.store %cst_6, %alloca_11[%c1] : memref<9xf64, 6>
      memref.store %cst_5, %alloca_11[%c2] : memref<9xf64, 6>
      memref.store %cst_4, %alloca_11[%c3] : memref<9xf64, 6>
      memref.store %cst_3, %alloca_11[%c4] : memref<9xf64, 6>
      memref.store %cst_2, %alloca_11[%c5] : memref<9xf64, 6>
      memref.store %cst_1, %alloca_11[%c6] : memref<9xf64, 6>
      memref.store %cst_0, %alloca_11[%c7] : memref<9xf64, 6>
      memref.store %cst_1, %alloca_11[%c8] : memref<9xf64, 6>
      %alloca_12 = memref.alloca() : memref<3xf64, 6>
      %alloca_13 = memref.alloca() : memref<3xf64, 6>
      memref.store %cst_1, %alloca_13[%c0] : memref<3xf64, 6>
      memref.store %cst_0, %alloca_13[%c1] : memref<3xf64, 6>
      memref.store %cst_1, %alloca_13[%c2] : memref<3xf64, 6>
      %alloca_14 = memref.alloca() : memref<3xf64, 6>
      memref.store %cst_4, %alloca_14[%c0] : memref<3xf64, 6>
      memref.store %cst_3, %alloca_14[%c1] : memref<3xf64, 6>
      memref.store %cst_2, %alloca_14[%c2] : memref<3xf64, 6>
      %alloca_15 = memref.alloca() : memref<3xf64, 6>
      memref.store %cst_7, %alloca_15[%c0] : memref<3xf64, 6>
      memref.store %cst_6, %alloca_15[%c1] : memref<3xf64, 6>
      memref.store %cst_5, %alloca_15[%c2] : memref<3xf64, 6>
      %alloca_16 = memref.alloca() : memref<3xf64, 6>
      memref.store %cst_8, %alloca_16[%c0] : memref<3xf64, 6>
      memref.store %cst_8, %alloca_16[%c1] : memref<3xf64, 6>
      memref.store %cst_8, %alloca_16[%c2] : memref<3xf64, 6>
      %alloca_17 = memref.alloca() : memref<3xf64, 6>
      %alloca_18 = memref.alloca() : memref<6xf64, 6>
      %alloca_19 = memref.alloca() : memref<3xf64, 6>
      %alloca_20 = memref.alloca() : memref<6xf64, 6>
      %alloca_21 = memref.alloca() : memref<3xf64, 6>
      %6 = arith.muli %arg16, %c128 : index
      %7 = arith.addi %6, %arg19 : index
      %8 = arith.cmpi ult, %7, %3 : index
      scf.if %8 {
        %9 = arith.index_cast %c3_i32 : i32 to index
        %10 = arith.muli %7, %9 : index
        %11 = arith.index_cast %c7_i32 : i32 to index
        %12 = arith.muli %7, %11 : index
        %13 = arith.index_cast %c0_i32 : i32 to index
        %14 = arith.addi %12, %13 : index
        %15 = arith.index_cast %c6_i32 : i32 to index
        %16 = arith.addi %14, %15 : index
        %17 = memref.load %arg7[%16] : memref<?xi32>
        %18 = arith.muli %17, %c3_i32 : i32
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %42 = arith.index_cast %c0_i32 : i32 to index
          %43 = arith.addi %42, %arg28 : index
          %44 = arith.index_cast %c0_i32 : i32 to index
          %45 = arith.addi %7, %44 : index
          %46 = memref.load %arg12[%45] : memref<?xi32>
          %47 = arith.index_cast %46 : i32 to index
          %48 = memref.load %arg11[%47] : memref<?xi32>
          %49 = arith.index_cast %48 : i32 to index
          %50 = memref.load %arg10[%49] : memref<?xi32>
          %51 = arith.index_cast %18 : i32 to index
          %52 = arith.addi %51, %arg28 : index
          %53 = memref.load %arg13[%52] : memref<?xi32>
          %54 = arith.addi %50, %53 : i32
          %55 = arith.index_cast %54 : i32 to index
          %56 = memref.load %arg9[%55] : memref<?xf64>
          memref.store %56, %alloca_21[%43] : memref<3xf64, 6>
        }
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %42 = arith.addi %10, %arg28 : index
          %43 = memref.load %arg5[%42] : memref<?xi32>
          %44 = arith.index_cast %43 : i32 to index
          %45 = memref.load %arg4[%44] : memref<?xi32>
          %46 = arith.index_cast %45 : i32 to index
          %47 = memref.load %arg3[%46] : memref<?xi32>
          %48 = arith.addi %12, %arg28 : index
          %49 = memref.load %arg7[%48] : memref<?xi32>
          %50 = arith.addi %49, %c0_i32 : i32
          %51 = arith.index_cast %50 : i32 to index
          %52 = memref.load %arg6[%51] : memref<?xi32>
          %53 = arith.muli %52, %c2_i32 : i32
          %54 = arith.addi %47, %53 : i32
          scf.for %arg29 = %c0 to %c2 step %c1 {
            %55 = arith.index_cast %c2_i32 : i32 to index
            %56 = arith.muli %arg28, %55 : index
            %57 = arith.index_cast %c0_i32 : i32 to index
            %58 = arith.addi %56, %57 : index
            %59 = arith.addi %58, %arg29 : index
            %60 = arith.index_cast %54 : i32 to index
            %61 = arith.addi %60, %arg29 : index
            %62 = memref.load %arg2[%61] : memref<?xf64>
            memref.store %62, %alloca_20[%59] : memref<6xf64, 6>
          }
        }
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %42 = memref.load %arg14[%arg28] : memref<?xi32>
          %43 = arith.index_cast %42 : i32 to index
          %44 = memref.load %alloca_21[%43] : memref<3xf64, 6>
          memref.store %44, %alloca_19[%arg28] : memref<3xf64, 6>
        }
        scf.for %arg28 = %c0 to %c3 step %c1 {
          scf.for %arg29 = %c0 to %c2 step %c1 {
            %42 = arith.index_cast %c2_i32 : i32 to index
            %43 = arith.muli %arg28, %42 : index
            %44 = arith.addi %43, %arg29 : index
            %45 = memref.load %arg8[%arg28] : memref<?xi32>
            %46 = arith.muli %45, %c2_i32 : i32
            %47 = arith.index_cast %46 : i32 to index
            %48 = arith.addi %47, %arg29 : index
            %49 = memref.load %alloca_20[%48] : memref<6xf64, 6>
            memref.store %49, %alloca_18[%44] : memref<6xf64, 6>
          }
        }
        %19 = arith.index_cast %c0_i32 : i32 to index
        %20 = memref.load %alloca_18[%19] : memref<6xf64, 6>
        %21 = arith.mulf %cst_9, %20 fastmath<fast> : f64
        %22 = arith.index_cast %c1_i32 : i32 to index
        %23 = memref.load %alloca_18[%22] : memref<6xf64, 6>
        %24 = arith.mulf %cst_9, %23 fastmath<fast> : f64
        %25 = arith.index_cast %c2_i32 : i32 to index
        %26 = memref.load %alloca_18[%25] : memref<6xf64, 6>
        %27 = arith.addf %21, %26 fastmath<fast> : f64
        %28 = arith.index_cast %c5_i32 : i32 to index
        %29 = memref.load %alloca_18[%28] : memref<6xf64, 6>
        %30 = arith.addf %24, %29 fastmath<fast> : f64
        %31 = arith.mulf %27, %30 fastmath<fast> : f64
        %32 = arith.index_cast %c4_i32 : i32 to index
        %33 = memref.load %alloca_18[%32] : memref<6xf64, 6>
        %34 = arith.addf %21, %33 fastmath<fast> : f64
        %35 = arith.index_cast %c3_i32 : i32 to index
        %36 = memref.load %alloca_18[%35] : memref<6xf64, 6>
        %37 = arith.addf %24, %36 fastmath<fast> : f64
        %38 = arith.mulf %34, %37 fastmath<fast> : f64
        %39 = arith.mulf %cst_9, %38 fastmath<fast> : f64
        %40 = arith.addf %31, %39 fastmath<fast> : f64
        %41 = math.absf %40 : f64
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %42 = memref.load %alloca_16[%arg28] : memref<3xf64, 6>
          %43 = arith.mulf %42, %41 fastmath<fast> : f64
          %44 = memref.load %alloca_15[%arg28] : memref<3xf64, 6>
          %45 = arith.index_cast %c0_i32 : i32 to index
          %46 = memref.load %alloca_19[%45] : memref<3xf64, 6>
          %47 = arith.mulf %44, %46 fastmath<fast> : f64
          %48 = memref.load %alloca_14[%arg28] : memref<3xf64, 6>
          %49 = arith.index_cast %c1_i32 : i32 to index
          %50 = memref.load %alloca_19[%49] : memref<3xf64, 6>
          %51 = arith.mulf %48, %50 fastmath<fast> : f64
          %52 = arith.addf %47, %51 fastmath<fast> : f64
          %53 = memref.load %alloca_13[%arg28] : memref<3xf64, 6>
          %54 = arith.index_cast %c2_i32 : i32 to index
          %55 = memref.load %alloca_19[%54] : memref<3xf64, 6>
          %56 = arith.mulf %53, %55 fastmath<fast> : f64
          %57 = arith.addf %52, %56 fastmath<fast> : f64
          %58 = arith.mulf %43, %57 fastmath<fast> : f64
          memref.store %58, %alloca_17[%arg28] : memref<3xf64, 6>
        }
        scf.for %arg28 = %c0 to %c3 step %c1 {
          memref.store %cst, %alloca_12[%arg28] : memref<3xf64, 6>
        }
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %42 = scf.for %arg29 = %c0 to %c3 step %c1 iter_args(%arg30 = %cst) -> (f64) {
            %49 = arith.muli %arg28, %c3 : index
            %50 = arith.addi %49, %arg29 : index
            %51 = memref.load %alloca_11[%50] : memref<9xf64, 6>
            %52 = memref.load %alloca_17[%arg29] : memref<3xf64, 6>
            %53 = arith.mulf %51, %52 fastmath<fast> : f64
            %54 = arith.addf %arg30, %53 fastmath<fast> : f64
            scf.yield %54 : f64
          }
          %43 = arith.index_cast %c0_i32 : i32 to index
          %44 = arith.addi %43, %arg28 : index
          %45 = arith.index_cast %c0_i32 : i32 to index
          %46 = arith.addi %45, %44 : index
          %47 = memref.load %alloca_12[%46] : memref<3xf64, 6>
          %48 = arith.addf %47, %42 fastmath<fast> : f64
          memref.store %48, %alloca_12[%46] : memref<3xf64, 6>
        }
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %42 = memref.load %arg14[%arg28] : memref<?xi32>
          %43 = arith.index_cast %42 : i32 to index
          %44 = memref.load %alloca_12[%arg28] : memref<3xf64, 6>
          memref.store %44, %alloca_10[%43] : memref<3xf64, 6>
        }
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %42 = arith.index_cast %c0_i32 : i32 to index
          %43 = arith.addi %42, %arg28 : index
          %44 = arith.index_cast %c0_i32 : i32 to index
          %45 = arith.addi %44, %arg28 : index
          %46 = memref.load %alloca_10[%45] : memref<3xf64, 6>
          memref.store %46, %alloca[%43] : memref<3xf64, 6>
        }
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %42 = arith.index_cast %c0_i32 : i32 to index
          %43 = arith.addi %7, %42 : index
          %44 = memref.load %arg12[%43] : memref<?xi32>
          %45 = arith.index_cast %44 : i32 to index
          %46 = memref.load %arg11[%45] : memref<?xi32>
          %47 = arith.index_cast %46 : i32 to index
          %48 = memref.load %arg10[%47] : memref<?xi32>
          %49 = arith.index_cast %18 : i32 to index
          %50 = arith.addi %49, %arg28 : index
          %51 = memref.load %arg13[%50] : memref<?xi32>
          %52 = arith.addi %48, %51 : i32
          %53 = arith.index_cast %52 : i32 to index
          %54 = arith.index_cast %c0_i32 : i32 to index
          %55 = arith.addi %54, %arg28 : index
          %56 = memref.load %alloca[%55] : memref<3xf64, 6>
          %57 = memref.load %arg15[%53] : memref<?xf64>
          %58 = arith.addf %57, %56 fastmath<fast> : f64
          memref.store %58, %arg15[%53] : memref<?xf64>
        }
      }
      gpu.terminator
    }
    return
  }
}

