module {
  func.func @imp_kernel(%arg0: memref<?xi64>, %arg1: memref<?xi64>, %arg2: memref<?xf32>, %arg3: memref<?xi32>, %arg4: memref<?xi32>, %arg5: memref<?xi32>, %arg6: memref<?xi32>, %arg7: memref<?xi32>, %arg8: memref<?xi32>, %arg9: memref<?xf32>, %arg10: memref<?xi32>, %arg11: memref<?xi32>, %arg12: memref<?xi32>, %arg13: memref<?xi32>, %arg14: memref<?xi32>, %arg15: memref<?xf32>) attributes {llvm.emit_c_interface} {
    %c8 = arith.constant 8 : index
    %c7 = arith.constant 7 : index
    %c6 = arith.constant 6 : index
    %c5 = arith.constant 5 : index
    %c4 = arith.constant 4 : index
    %cst = arith.constant 0.000000e+00 : f32
    %cst_0 = arith.constant 0.0265346766 : f32
    %cst_1 = arith.constant 0.946930646 : f32
    %cst_2 = arith.constant 0.166666672 : f32
    %c4_i32 = arith.constant 4 : i32
    %c5_i32 = arith.constant 5 : i32
    %c1_i32 = arith.constant 1 : i32
    %cst_3 = arith.constant -1.000000e+00 : f32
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
      %alloca = memref.alloca() : memref<3xf32, 6>
      %alloca_4 = memref.alloca() : memref<3xf32, 6>
      %alloca_5 = memref.alloca() : memref<9xf32, 6>
      memref.store %cst_1, %alloca_5[%c0] : memref<9xf32, 6>
      memref.store %cst_0, %alloca_5[%c1] : memref<9xf32, 6>
      memref.store %cst_0, %alloca_5[%c2] : memref<9xf32, 6>
      memref.store %cst_0, %alloca_5[%c3] : memref<9xf32, 6>
      memref.store %cst_0, %alloca_5[%c4] : memref<9xf32, 6>
      memref.store %cst_1, %alloca_5[%c5] : memref<9xf32, 6>
      memref.store %cst_0, %alloca_5[%c6] : memref<9xf32, 6>
      memref.store %cst_1, %alloca_5[%c7] : memref<9xf32, 6>
      memref.store %cst_0, %alloca_5[%c8] : memref<9xf32, 6>
      %alloca_6 = memref.alloca() : memref<3xf32, 6>
      %alloca_7 = memref.alloca() : memref<3xf32, 6>
      memref.store %cst_0, %alloca_7[%c0] : memref<3xf32, 6>
      memref.store %cst_1, %alloca_7[%c1] : memref<3xf32, 6>
      memref.store %cst_0, %alloca_7[%c2] : memref<3xf32, 6>
      %alloca_8 = memref.alloca() : memref<3xf32, 6>
      memref.store %cst_0, %alloca_8[%c0] : memref<3xf32, 6>
      memref.store %cst_0, %alloca_8[%c1] : memref<3xf32, 6>
      memref.store %cst_1, %alloca_8[%c2] : memref<3xf32, 6>
      %alloca_9 = memref.alloca() : memref<3xf32, 6>
      memref.store %cst_1, %alloca_9[%c0] : memref<3xf32, 6>
      memref.store %cst_0, %alloca_9[%c1] : memref<3xf32, 6>
      memref.store %cst_0, %alloca_9[%c2] : memref<3xf32, 6>
      %alloca_10 = memref.alloca() : memref<3xf32, 6>
      memref.store %cst_2, %alloca_10[%c0] : memref<3xf32, 6>
      memref.store %cst_2, %alloca_10[%c1] : memref<3xf32, 6>
      memref.store %cst_2, %alloca_10[%c2] : memref<3xf32, 6>
      %alloca_11 = memref.alloca() : memref<3xf32, 6>
      %alloca_12 = memref.alloca() : memref<6xf32, 6>
      %alloca_13 = memref.alloca() : memref<3xf32, 6>
      %alloca_14 = memref.alloca() : memref<6xf32, 6>
      %alloca_15 = memref.alloca() : memref<3xf32, 6>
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
          %56 = memref.load %arg9[%55] : memref<?xf32>
          memref.store %56, %alloca_15[%43] : memref<3xf32, 6>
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
            %62 = memref.load %arg2[%61] : memref<?xf32>
            memref.store %62, %alloca_14[%59] : memref<6xf32, 6>
          }
        }
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %42 = memref.load %arg14[%arg28] : memref<?xi32>
          %43 = arith.index_cast %42 : i32 to index
          %44 = memref.load %alloca_15[%43] : memref<3xf32, 6>
          memref.store %44, %alloca_13[%arg28] : memref<3xf32, 6>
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
            %49 = memref.load %alloca_14[%48] : memref<6xf32, 6>
            memref.store %49, %alloca_12[%44] : memref<6xf32, 6>
          }
        }
        %19 = arith.index_cast %c0_i32 : i32 to index
        %20 = memref.load %alloca_12[%19] : memref<6xf32, 6>
        %21 = arith.mulf %cst_3, %20 fastmath<fast> : f32
        %22 = arith.index_cast %c1_i32 : i32 to index
        %23 = memref.load %alloca_12[%22] : memref<6xf32, 6>
        %24 = arith.mulf %cst_3, %23 fastmath<fast> : f32
        %25 = arith.index_cast %c2_i32 : i32 to index
        %26 = memref.load %alloca_12[%25] : memref<6xf32, 6>
        %27 = arith.addf %21, %26 fastmath<fast> : f32
        %28 = arith.index_cast %c5_i32 : i32 to index
        %29 = memref.load %alloca_12[%28] : memref<6xf32, 6>
        %30 = arith.addf %24, %29 fastmath<fast> : f32
        %31 = arith.mulf %27, %30 fastmath<fast> : f32
        %32 = arith.index_cast %c4_i32 : i32 to index
        %33 = memref.load %alloca_12[%32] : memref<6xf32, 6>
        %34 = arith.addf %21, %33 fastmath<fast> : f32
        %35 = arith.index_cast %c3_i32 : i32 to index
        %36 = memref.load %alloca_12[%35] : memref<6xf32, 6>
        %37 = arith.addf %24, %36 fastmath<fast> : f32
        %38 = arith.mulf %34, %37 fastmath<fast> : f32
        %39 = arith.mulf %cst_3, %38 fastmath<fast> : f32
        %40 = arith.addf %31, %39 fastmath<fast> : f32
        %41 = math.absf %40 : f32
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %42 = memref.load %alloca_10[%arg28] : memref<3xf32, 6>
          %43 = arith.mulf %42, %41 fastmath<fast> : f32
          %44 = memref.load %alloca_9[%arg28] : memref<3xf32, 6>
          %45 = arith.index_cast %c0_i32 : i32 to index
          %46 = memref.load %alloca_13[%45] : memref<3xf32, 6>
          %47 = arith.mulf %44, %46 fastmath<fast> : f32
          %48 = memref.load %alloca_8[%arg28] : memref<3xf32, 6>
          %49 = arith.index_cast %c1_i32 : i32 to index
          %50 = memref.load %alloca_13[%49] : memref<3xf32, 6>
          %51 = arith.mulf %48, %50 fastmath<fast> : f32
          %52 = arith.addf %47, %51 fastmath<fast> : f32
          %53 = memref.load %alloca_7[%arg28] : memref<3xf32, 6>
          %54 = arith.index_cast %c2_i32 : i32 to index
          %55 = memref.load %alloca_13[%54] : memref<3xf32, 6>
          %56 = arith.mulf %53, %55 fastmath<fast> : f32
          %57 = arith.addf %52, %56 fastmath<fast> : f32
          %58 = arith.mulf %43, %57 fastmath<fast> : f32
          memref.store %58, %alloca_11[%arg28] : memref<3xf32, 6>
        }
        scf.for %arg28 = %c0 to %c3 step %c1 {
          memref.store %cst, %alloca_6[%arg28] : memref<3xf32, 6>
        }
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %42 = scf.for %arg29 = %c0 to %c3 step %c1 iter_args(%arg30 = %cst) -> (f32) {
            %49 = arith.muli %arg28, %c3 : index
            %50 = arith.addi %49, %arg29 : index
            %51 = memref.load %alloca_5[%50] : memref<9xf32, 6>
            %52 = memref.load %alloca_11[%arg29] : memref<3xf32, 6>
            %53 = arith.mulf %51, %52 fastmath<fast> : f32
            %54 = arith.addf %arg30, %53 fastmath<fast> : f32
            scf.yield %54 : f32
          }
          %43 = arith.index_cast %c0_i32 : i32 to index
          %44 = arith.addi %43, %arg28 : index
          %45 = arith.index_cast %c0_i32 : i32 to index
          %46 = arith.addi %45, %44 : index
          %47 = memref.load %alloca_6[%46] : memref<3xf32, 6>
          %48 = arith.addf %47, %42 fastmath<fast> : f32
          memref.store %48, %alloca_6[%46] : memref<3xf32, 6>
        }
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %42 = memref.load %arg14[%arg28] : memref<?xi32>
          %43 = arith.index_cast %42 : i32 to index
          %44 = memref.load %alloca_6[%arg28] : memref<3xf32, 6>
          memref.store %44, %alloca_4[%43] : memref<3xf32, 6>
        }
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %42 = arith.index_cast %c0_i32 : i32 to index
          %43 = arith.addi %42, %arg28 : index
          %44 = arith.index_cast %c0_i32 : i32 to index
          %45 = arith.addi %44, %arg28 : index
          %46 = memref.load %alloca_4[%45] : memref<3xf32, 6>
          memref.store %46, %alloca[%43] : memref<3xf32, 6>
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
          %56 = memref.load %alloca[%55] : memref<3xf32, 6>
          %57 = memref.load %arg15[%53] : memref<?xf32>
          %58 = arith.addf %57, %56 fastmath<fast> : f32
          memref.store %58, %arg15[%53] : memref<?xf32>
        }
      }
      gpu.terminator
    }
    return
  }
}

