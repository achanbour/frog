#map = affine_map<(d0) -> (d0)>
#map1 = affine_map<(d0, d1) -> (d0)>
#map2 = affine_map<(d0, d1) -> (d0, d1)>
module {
  memref.global "private" constant @literal_0 : memref<3xf64> = dense<0.16666666666666666>
  memref.global "private" constant @literal_1 : memref<3xf64> = dense<[0.94693064563528151, 0.026534677182359634, 0.026534677182359447]>
  memref.global "private" constant @literal_2 : memref<3xf64> = dense<[0.026534677182359141, 0.026534677182359245, 0.94693064563528118]>
  memref.global "private" constant @literal_3 : memref<3xf64> = dense<[0.026534677182359287, 0.94693064563528107, 0.026534677182359287]>
  memref.global "private" constant @literal_4 : memref<9xf64> = dense<[0.94693064563528151, 0.026534677182359634, 0.026534677182359447, 0.026534677182359141, 0.026534677182359245, 0.94693064563528118, 0.026534677182359287, 0.94693064563528107, 0.026534677182359287]>
  func.func @imp_kernel(%arg0: memref<?xi64>, %arg1: memref<?xi64>, %arg2: memref<?xf64>, %arg3: memref<?xi32>, %arg4: memref<?xi32>, %arg5: memref<?xi32>, %arg6: memref<?xi32>, %arg7: memref<?xi32>, %arg8: memref<?xi32>, %arg9: memref<?xf64>, %arg10: memref<?xi32>, %arg11: memref<?xi32>, %arg12: memref<?xi32>, %arg13: memref<?xi32>, %arg14: memref<?xi32>, %arg15: memref<?xf64>) attributes {llvm.emit_c_interface} {
    %cst = arith.constant 0.000000e+00 : f64
    %c4_i32 = arith.constant 4 : i32
    %c5_i32 = arith.constant 5 : i32
    %c1_i32 = arith.constant 1 : i32
    %cst_0 = arith.constant -1.000000e+00 : f64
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
        %14 = arith.index_cast %c3_i32 : i32 to index
        %15 = arith.muli %12, %14 : index
        %16 = arith.index_cast %c7_i32 : i32 to index
        %17 = arith.muli %12, %16 : index
        %18 = arith.index_cast %c0_i32 : i32 to index
        %19 = arith.addi %17, %18 : index
        %20 = arith.index_cast %c6_i32 : i32 to index
        %21 = arith.addi %19, %20 : index
        %22 = memref.load %arg7[%21] : memref<?xi32>
        %23 = arith.muli %22, %c3_i32 : i32
        %24 = arith.index_cast %23 : i32 to index
        %25 = arith.addi %24, %c0 : index
        %reinterpret_cast = memref.reinterpret_cast %arg13 to offset: [%25], sizes: [3], strides: [1] : memref<?xi32> to memref<3xi32, strided<[1], offset: ?>>
        %26 = arith.index_cast %c0_i32 : i32 to index
        %27 = arith.addi %26, %c0 : index
        %reinterpret_cast_8 = memref.reinterpret_cast %alloca_7 to offset: [%27], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        %28 = bufferization.to_tensor %reinterpret_cast restrict : memref<3xi32, strided<[1], offset: ?>> to tensor<3xi32>
        %29 = bufferization.to_tensor %reinterpret_cast_8 restrict writable : memref<3xf64, strided<[1], offset: ?>, 6> to tensor<3xf64>
        %30 = bufferization.to_tensor %arg9 restrict : memref<?xf64> to tensor<?xf64>
        %31 = bufferization.to_tensor %arg10 restrict : memref<?xi32> to tensor<?xi32>
        %32 = bufferization.to_tensor %arg11 restrict : memref<?xi32> to tensor<?xi32>
        %33 = bufferization.to_tensor %arg12 restrict : memref<?xi32> to tensor<?xi32>
        %34 = bufferization.to_tensor %arg7 restrict : memref<?xi32> to tensor<?xi32>
        %35 = linalg.generic {indexing_maps = [#map, #map], iterator_types = ["parallel"]} ins(%28 : tensor<3xi32>) outs(%29 : tensor<3xf64>) {
        ^bb0(%in: i32, %out: f64):
          %110 = linalg.index 0 : index
          %111 = arith.index_cast %c0_i32 : i32 to index
          %112 = arith.addi %12, %111 : index
          %extracted = tensor.extract %33[%112] : tensor<?xi32>
          %113 = arith.index_cast %extracted : i32 to index
          %extracted_25 = tensor.extract %32[%113] : tensor<?xi32>
          %114 = arith.index_cast %extracted_25 : i32 to index
          %extracted_26 = tensor.extract %31[%114] : tensor<?xi32>
          %115 = arith.addi %extracted_26, %in : i32
          %116 = arith.index_cast %115 : i32 to index
          %extracted_27 = tensor.extract %30[%116] : tensor<?xf64>
          linalg.yield %extracted_27 : f64
        } -> tensor<3xf64>
        bufferization.materialize_in_destination %35 in restrict writable %reinterpret_cast_8 : (tensor<3xf64>, memref<3xf64, strided<[1], offset: ?>, 6>) -> ()
        %36 = arith.addi %15, %c0 : index
        %reinterpret_cast_9 = memref.reinterpret_cast %arg5 to offset: [%36], sizes: [3], strides: [1] : memref<?xi32> to memref<3xi32, strided<[1], offset: ?>>
        %37 = arith.addi %17, %c0 : index
        %reinterpret_cast_10 = memref.reinterpret_cast %arg7 to offset: [%37], sizes: [3], strides: [1] : memref<?xi32> to memref<3xi32, strided<[1], offset: ?>>
        %38 = arith.index_cast %c2_i32 : i32 to index
        %39 = arith.muli %c0, %38 : index
        %40 = arith.index_cast %c0_i32 : i32 to index
        %41 = arith.addi %39, %40 : index
        %42 = arith.addi %41, %c0 : index
        %reinterpret_cast_11 = memref.reinterpret_cast %alloca_6 to offset: [%42], sizes: [3, 2], strides: [2, 1] : memref<6xf64, 6> to memref<3x2xf64, strided<[2, 1], offset: ?>, 6>
        %43 = bufferization.to_tensor %reinterpret_cast_9 restrict : memref<3xi32, strided<[1], offset: ?>> to tensor<3xi32>
        %44 = bufferization.to_tensor %reinterpret_cast_10 restrict : memref<3xi32, strided<[1], offset: ?>> to tensor<3xi32>
        %45 = bufferization.to_tensor %reinterpret_cast_11 restrict writable : memref<3x2xf64, strided<[2, 1], offset: ?>, 6> to tensor<3x2xf64>
        %46 = bufferization.to_tensor %arg2 restrict : memref<?xf64> to tensor<?xf64>
        %47 = bufferization.to_tensor %arg3 restrict : memref<?xi32> to tensor<?xi32>
        %48 = bufferization.to_tensor %arg4 restrict : memref<?xi32> to tensor<?xi32>
        %49 = bufferization.to_tensor %arg6 restrict : memref<?xi32> to tensor<?xi32>
        %50 = linalg.generic {indexing_maps = [#map1, #map1, #map2], iterator_types = ["parallel", "parallel"]} ins(%43, %44 : tensor<3xi32>, tensor<3xi32>) outs(%45 : tensor<3x2xf64>) {
        ^bb0(%in: i32, %in_25: i32, %out: f64):
          %110 = linalg.index 0 : index
          %111 = linalg.index 1 : index
          %112 = arith.index_cast %in : i32 to index
          %extracted = tensor.extract %48[%112] : tensor<?xi32>
          %113 = arith.index_cast %extracted : i32 to index
          %extracted_26 = tensor.extract %47[%113] : tensor<?xi32>
          %114 = arith.addi %in_25, %c0_i32 : i32
          %115 = arith.index_cast %114 : i32 to index
          %extracted_27 = tensor.extract %49[%115] : tensor<?xi32>
          %116 = arith.muli %extracted_27, %c2_i32 : i32
          %117 = arith.addi %extracted_26, %116 : i32
          %118 = arith.index_cast %117 : i32 to index
          %119 = arith.addi %118, %111 : index
          %extracted_28 = tensor.extract %46[%119] : tensor<?xf64>
          linalg.yield %extracted_28 : f64
        } -> tensor<3x2xf64>
        bufferization.materialize_in_destination %50 in restrict writable %reinterpret_cast_11 : (tensor<3x2xf64>, memref<3x2xf64, strided<[2, 1], offset: ?>, 6>) -> ()
        %reinterpret_cast_12 = memref.reinterpret_cast %arg14 to offset: [%c0], sizes: [3], strides: [1] : memref<?xi32> to memref<3xi32, strided<[1], offset: ?>>
        %reinterpret_cast_13 = memref.reinterpret_cast %alloca_5 to offset: [%c0], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        %51 = bufferization.to_tensor %reinterpret_cast_12 restrict : memref<3xi32, strided<[1], offset: ?>> to tensor<3xi32>
        %52 = bufferization.to_tensor %reinterpret_cast_13 restrict writable : memref<3xf64, strided<[1], offset: ?>, 6> to tensor<3xf64>
        %53 = bufferization.to_tensor %alloca_7 restrict : memref<3xf64, 6> to tensor<3xf64>
        %54 = linalg.generic {indexing_maps = [#map, #map], iterator_types = ["parallel"]} ins(%51 : tensor<3xi32>) outs(%52 : tensor<3xf64>) {
        ^bb0(%in: i32, %out: f64):
          %110 = linalg.index 0 : index
          %111 = arith.index_cast %in : i32 to index
          %extracted = tensor.extract %53[%111] : tensor<3xf64>
          linalg.yield %extracted : f64
        } -> tensor<3xf64>
        bufferization.materialize_in_destination %54 in restrict writable %reinterpret_cast_13 : (tensor<3xf64>, memref<3xf64, strided<[1], offset: ?>, 6>) -> ()
        %reinterpret_cast_14 = memref.reinterpret_cast %arg8 to offset: [%c0], sizes: [3], strides: [1] : memref<?xi32> to memref<3xi32, strided<[1], offset: ?>>
        %55 = arith.index_cast %c2_i32 : i32 to index
        %56 = arith.muli %c0, %55 : index
        %57 = arith.addi %56, %c0 : index
        %reinterpret_cast_15 = memref.reinterpret_cast %alloca_4 to offset: [%57], sizes: [3, 2], strides: [2, 1] : memref<6xf64, 6> to memref<3x2xf64, strided<[2, 1], offset: ?>, 6>
        %58 = bufferization.to_tensor %reinterpret_cast_14 restrict : memref<3xi32, strided<[1], offset: ?>> to tensor<3xi32>
        %59 = bufferization.to_tensor %reinterpret_cast_15 restrict writable : memref<3x2xf64, strided<[2, 1], offset: ?>, 6> to tensor<3x2xf64>
        %60 = bufferization.to_tensor %alloca_6 restrict : memref<6xf64, 6> to tensor<6xf64>
        %61 = linalg.generic {indexing_maps = [#map1, #map2], iterator_types = ["parallel", "parallel"]} ins(%58 : tensor<3xi32>) outs(%59 : tensor<3x2xf64>) {
        ^bb0(%in: i32, %out: f64):
          %110 = linalg.index 0 : index
          %111 = linalg.index 1 : index
          %112 = arith.muli %in, %c2_i32 : i32
          %113 = arith.index_cast %112 : i32 to index
          %114 = arith.addi %113, %111 : index
          %extracted = tensor.extract %60[%114] : tensor<6xf64>
          linalg.yield %extracted : f64
        } -> tensor<3x2xf64>
        bufferization.materialize_in_destination %61 in restrict writable %reinterpret_cast_15 : (tensor<3x2xf64>, memref<3x2xf64, strided<[2, 1], offset: ?>, 6>) -> ()
        %62 = arith.index_cast %c0_i32 : i32 to index
        %63 = memref.load %alloca_4[%62] : memref<6xf64, 6>
        %64 = arith.mulf %cst_0, %63 fastmath<fast> : f64
        %65 = arith.index_cast %c1_i32 : i32 to index
        %66 = memref.load %alloca_4[%65] : memref<6xf64, 6>
        %67 = arith.mulf %cst_0, %66 fastmath<fast> : f64
        %68 = arith.index_cast %c2_i32 : i32 to index
        %69 = memref.load %alloca_4[%68] : memref<6xf64, 6>
        %70 = arith.addf %64, %69 fastmath<fast> : f64
        %71 = arith.index_cast %c5_i32 : i32 to index
        %72 = memref.load %alloca_4[%71] : memref<6xf64, 6>
        %73 = arith.addf %67, %72 fastmath<fast> : f64
        %74 = arith.mulf %70, %73 fastmath<fast> : f64
        %75 = arith.index_cast %c4_i32 : i32 to index
        %76 = memref.load %alloca_4[%75] : memref<6xf64, 6>
        %77 = arith.addf %64, %76 fastmath<fast> : f64
        %78 = arith.index_cast %c3_i32 : i32 to index
        %79 = memref.load %alloca_4[%78] : memref<6xf64, 6>
        %80 = arith.addf %67, %79 fastmath<fast> : f64
        %81 = arith.mulf %77, %80 fastmath<fast> : f64
        %82 = arith.mulf %cst_0, %81 fastmath<fast> : f64
        %83 = arith.addf %74, %82 fastmath<fast> : f64
        %84 = math.absf %83 : f64
        %reinterpret_cast_16 = memref.reinterpret_cast %10 to offset: [%c0], sizes: [3], strides: [1] : memref<3xf64> to memref<3xf64, strided<[1], offset: ?>>
        %reinterpret_cast_17 = memref.reinterpret_cast %9 to offset: [%c0], sizes: [3], strides: [1] : memref<3xf64> to memref<3xf64, strided<[1], offset: ?>>
        %reinterpret_cast_18 = memref.reinterpret_cast %8 to offset: [%c0], sizes: [3], strides: [1] : memref<3xf64> to memref<3xf64, strided<[1], offset: ?>>
        %reinterpret_cast_19 = memref.reinterpret_cast %7 to offset: [%c0], sizes: [3], strides: [1] : memref<3xf64> to memref<3xf64, strided<[1], offset: ?>>
        %reinterpret_cast_20 = memref.reinterpret_cast %alloca_3 to offset: [%c0], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        %85 = bufferization.to_tensor %reinterpret_cast_16 restrict : memref<3xf64, strided<[1], offset: ?>> to tensor<3xf64>
        %86 = bufferization.to_tensor %reinterpret_cast_17 restrict : memref<3xf64, strided<[1], offset: ?>> to tensor<3xf64>
        %87 = bufferization.to_tensor %reinterpret_cast_18 restrict : memref<3xf64, strided<[1], offset: ?>> to tensor<3xf64>
        %88 = bufferization.to_tensor %reinterpret_cast_19 restrict : memref<3xf64, strided<[1], offset: ?>> to tensor<3xf64>
        %89 = bufferization.to_tensor %reinterpret_cast_20 restrict writable : memref<3xf64, strided<[1], offset: ?>, 6> to tensor<3xf64>
        %90 = bufferization.to_tensor %alloca_4 restrict : memref<6xf64, 6> to tensor<6xf64>
        %91 = bufferization.to_tensor %alloca_5 restrict : memref<3xf64, 6> to tensor<3xf64>
        %92 = linalg.generic {indexing_maps = [#map, #map, #map, #map, #map], iterator_types = ["parallel"]} ins(%85, %86, %87, %88 : tensor<3xf64>, tensor<3xf64>, tensor<3xf64>, tensor<3xf64>) outs(%89 : tensor<3xf64>) {
        ^bb0(%in: f64, %in_25: f64, %in_26: f64, %in_27: f64, %out: f64):
          %110 = linalg.index 0 : index
          %111 = arith.mulf %in, %84 fastmath<fast> : f64
          %112 = arith.index_cast %c0_i32 : i32 to index
          %extracted = tensor.extract %91[%112] : tensor<3xf64>
          %113 = arith.mulf %in_25, %extracted fastmath<fast> : f64
          %114 = arith.index_cast %c1_i32 : i32 to index
          %extracted_28 = tensor.extract %91[%114] : tensor<3xf64>
          %115 = arith.mulf %in_26, %extracted_28 fastmath<fast> : f64
          %116 = arith.addf %113, %115 fastmath<fast> : f64
          %117 = arith.index_cast %c2_i32 : i32 to index
          %extracted_29 = tensor.extract %91[%117] : tensor<3xf64>
          %118 = arith.mulf %in_27, %extracted_29 fastmath<fast> : f64
          %119 = arith.addf %116, %118 fastmath<fast> : f64
          %120 = arith.mulf %111, %119 fastmath<fast> : f64
          linalg.yield %120 : f64
        } -> tensor<3xf64>
        bufferization.materialize_in_destination %92 in restrict writable %reinterpret_cast_20 : (tensor<3xf64>, memref<3xf64, strided<[1], offset: ?>, 6>) -> ()
        %reinterpret_cast_21 = memref.reinterpret_cast %alloca_2 to offset: [%c0], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        %93 = bufferization.to_tensor %reinterpret_cast_21 restrict writable : memref<3xf64, strided<[1], offset: ?>, 6> to tensor<3xf64>
        %94 = linalg.generic {indexing_maps = [#map], iterator_types = ["parallel"]} outs(%93 : tensor<3xf64>) {
        ^bb0(%out: f64):
          %110 = linalg.index 0 : index
          linalg.yield %cst : f64
        } -> tensor<3xf64>
        bufferization.materialize_in_destination %94 in restrict writable %reinterpret_cast_21 : (tensor<3xf64>, memref<3xf64, strided<[1], offset: ?>, 6>) -> ()
        %95 = arith.index_cast %c0_i32 : i32 to index
        %96 = arith.addi %95, %c0 : index
        %97 = arith.index_cast %c0_i32 : i32 to index
        %98 = arith.addi %97, %96 : index
        %reinterpret_cast_22 = memref.reinterpret_cast %alloca_2 to offset: [%98], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        %99 = bufferization.to_tensor %reinterpret_cast_22 restrict writable : memref<3xf64, strided<[1], offset: ?>, 6> to tensor<3xf64>
        %100 = bufferization.to_tensor %6 restrict : memref<9xf64> to tensor<9xf64>
        %101 = bufferization.to_tensor %alloca_3 restrict : memref<3xf64, 6> to tensor<3xf64>
        %102 = linalg.generic {indexing_maps = [#map], iterator_types = ["parallel"]} outs(%99 : tensor<3xf64>) {
        ^bb0(%out: f64):
          %110 = linalg.index 0 : index
          %111 = scf.for %arg28 = %c0 to %c3 step %c1 iter_args(%arg29 = %cst) -> (f64) {
            %113 = arith.muli %110, %c3 : index
            %114 = arith.addi %113, %arg28 : index
            %extracted = tensor.extract %100[%114] : tensor<9xf64>
            %extracted_25 = tensor.extract %101[%arg28] : tensor<3xf64>
            %115 = arith.mulf %extracted, %extracted_25 fastmath<fast> : f64
            %116 = arith.addf %arg29, %115 fastmath<fast> : f64
            scf.yield %116 : f64
          }
          %112 = arith.addf %out, %111 fastmath<fast> : f64
          linalg.yield %112 : f64
        } -> tensor<3xf64>
        bufferization.materialize_in_destination %102 in restrict writable %reinterpret_cast_22 : (tensor<3xf64>, memref<3xf64, strided<[1], offset: ?>, 6>) -> ()
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %110 = memref.load %arg14[%arg28] : memref<?xi32>
          %111 = arith.index_cast %110 : i32 to index
          %112 = memref.load %alloca_2[%arg28] : memref<3xf64, 6>
          memref.store %112, %alloca_1[%111] : memref<3xf64, 6>
        }
        %103 = arith.index_cast %c0_i32 : i32 to index
        %104 = arith.addi %103, %c0 : index
        %reinterpret_cast_23 = memref.reinterpret_cast %alloca_1 to offset: [%104], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        %105 = arith.index_cast %c0_i32 : i32 to index
        %106 = arith.addi %105, %c0 : index
        %reinterpret_cast_24 = memref.reinterpret_cast %alloca to offset: [%106], sizes: [3], strides: [1] : memref<3xf64, 6> to memref<3xf64, strided<[1], offset: ?>, 6>
        %107 = bufferization.to_tensor %reinterpret_cast_23 restrict : memref<3xf64, strided<[1], offset: ?>, 6> to tensor<3xf64>
        %108 = bufferization.to_tensor %reinterpret_cast_24 restrict writable : memref<3xf64, strided<[1], offset: ?>, 6> to tensor<3xf64>
        %109 = linalg.generic {indexing_maps = [#map, #map], iterator_types = ["parallel"]} ins(%107 : tensor<3xf64>) outs(%108 : tensor<3xf64>) {
        ^bb0(%in: f64, %out: f64):
          %110 = linalg.index 0 : index
          linalg.yield %in : f64
        } -> tensor<3xf64>
        bufferization.materialize_in_destination %109 in restrict writable %reinterpret_cast_24 : (tensor<3xf64>, memref<3xf64, strided<[1], offset: ?>, 6>) -> ()
        scf.for %arg28 = %c0 to %c3 step %c1 {
          %110 = arith.index_cast %c0_i32 : i32 to index
          %111 = arith.addi %12, %110 : index
          %112 = memref.load %arg12[%111] : memref<?xi32>
          %113 = arith.index_cast %112 : i32 to index
          %114 = memref.load %arg11[%113] : memref<?xi32>
          %115 = arith.index_cast %114 : i32 to index
          %116 = memref.load %arg10[%115] : memref<?xi32>
          %117 = arith.index_cast %23 : i32 to index
          %118 = arith.addi %117, %arg28 : index
          %119 = memref.load %arg13[%118] : memref<?xi32>
          %120 = arith.addi %116, %119 : i32
          %121 = arith.index_cast %120 : i32 to index
          %122 = arith.index_cast %c0_i32 : i32 to index
          %123 = arith.addi %122, %arg28 : index
          %124 = memref.load %alloca[%123] : memref<3xf64, 6>
          %125 = memref.atomic_rmw addf %124, %arg15[%121] : (f64, memref<?xf64>) -> f64
        }
      }
      gpu.terminator
    }
    return
  }
}
