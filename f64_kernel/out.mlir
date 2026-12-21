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
  spirv.module @__spv__imp_kernel_kernel Logical GLSL450 requires #spirv.vce<v1.0, [Int64, Shader, Float64, Matrix], [SPV_KHR_storage_buffer_storage_class]> attributes {spirv.target_env = #spirv.target_env<#spirv.vce<v1.3, [Shader, Int64, Float64], [SPV_KHR_storage_buffer_storage_class]>, #spirv.resource_limits<>>} {
    spirv.GlobalVariable @__builtin__LocalInvocationId__ built_in("LocalInvocationId") : !spirv.ptr<vector<3xi32>, Input>
    spirv.GlobalVariable @__builtin__WorkgroupId__ built_in("WorkgroupId") : !spirv.ptr<vector<3xi32>, Input>
    spirv.GlobalVariable @imp_kernel_kernel_arg_0 bind(0, 0) : !spirv.ptr<!spirv.struct<(i64 [0])>, StorageBuffer>
    spirv.GlobalVariable @imp_kernel_kernel_arg_1 bind(0, 1) : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
    spirv.GlobalVariable @imp_kernel_kernel_arg_2 bind(0, 2) : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
    spirv.GlobalVariable @imp_kernel_kernel_arg_3 bind(0, 3) : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
    spirv.GlobalVariable @imp_kernel_kernel_arg_4 bind(0, 4) : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
    spirv.GlobalVariable @imp_kernel_kernel_arg_5 bind(0, 5) : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
    spirv.GlobalVariable @imp_kernel_kernel_arg_6 bind(0, 6) : !spirv.ptr<!spirv.struct<(!spirv.rtarray<f64, stride=8> [0])>, StorageBuffer>
    spirv.GlobalVariable @imp_kernel_kernel_arg_7 bind(0, 7) : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
    spirv.GlobalVariable @imp_kernel_kernel_arg_8 bind(0, 8) : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
    spirv.GlobalVariable @imp_kernel_kernel_arg_9 bind(0, 9) : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
    spirv.GlobalVariable @imp_kernel_kernel_arg_10 bind(0, 10) : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
    spirv.GlobalVariable @imp_kernel_kernel_arg_11 bind(0, 11) : !spirv.ptr<!spirv.struct<(!spirv.rtarray<f64, stride=8> [0])>, StorageBuffer>
    spirv.GlobalVariable @imp_kernel_kernel_arg_12 bind(0, 12) : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
    spirv.GlobalVariable @imp_kernel_kernel_arg_13 bind(0, 13) : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
    spirv.GlobalVariable @imp_kernel_kernel_arg_14 bind(0, 14) : !spirv.ptr<!spirv.struct<(!spirv.rtarray<f64, stride=8> [0])>, StorageBuffer>
    spirv.func @imp_kernel_kernel() "None" attributes {known_block_size = array<i32: 128, 1, 1>, workgroup_attributions = 0 : i64} {
      %imp_kernel_kernel_arg_0_addr = spirv.mlir.addressof @imp_kernel_kernel_arg_0 : !spirv.ptr<!spirv.struct<(i64 [0])>, StorageBuffer>
      %cst0_i32 = spirv.Constant 0 : i32
      %0 = spirv.AccessChain %imp_kernel_kernel_arg_0_addr[%cst0_i32] : !spirv.ptr<!spirv.struct<(i64 [0])>, StorageBuffer>, i32 -> !spirv.ptr<i64, StorageBuffer>
      %1 = spirv.Load "StorageBuffer" %0 : i64
      %imp_kernel_kernel_arg_1_addr = spirv.mlir.addressof @imp_kernel_kernel_arg_1 : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
      %imp_kernel_kernel_arg_2_addr = spirv.mlir.addressof @imp_kernel_kernel_arg_2 : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
      %imp_kernel_kernel_arg_3_addr = spirv.mlir.addressof @imp_kernel_kernel_arg_3 : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
      %imp_kernel_kernel_arg_4_addr = spirv.mlir.addressof @imp_kernel_kernel_arg_4 : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
      %imp_kernel_kernel_arg_5_addr = spirv.mlir.addressof @imp_kernel_kernel_arg_5 : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
      %imp_kernel_kernel_arg_6_addr = spirv.mlir.addressof @imp_kernel_kernel_arg_6 : !spirv.ptr<!spirv.struct<(!spirv.rtarray<f64, stride=8> [0])>, StorageBuffer>
      %imp_kernel_kernel_arg_7_addr = spirv.mlir.addressof @imp_kernel_kernel_arg_7 : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
      %imp_kernel_kernel_arg_8_addr = spirv.mlir.addressof @imp_kernel_kernel_arg_8 : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
      %imp_kernel_kernel_arg_9_addr = spirv.mlir.addressof @imp_kernel_kernel_arg_9 : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
      %imp_kernel_kernel_arg_10_addr = spirv.mlir.addressof @imp_kernel_kernel_arg_10 : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
      %imp_kernel_kernel_arg_11_addr = spirv.mlir.addressof @imp_kernel_kernel_arg_11 : !spirv.ptr<!spirv.struct<(!spirv.rtarray<f64, stride=8> [0])>, StorageBuffer>
      %imp_kernel_kernel_arg_12_addr = spirv.mlir.addressof @imp_kernel_kernel_arg_12 : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
      %imp_kernel_kernel_arg_13_addr = spirv.mlir.addressof @imp_kernel_kernel_arg_13 : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>
      %imp_kernel_kernel_arg_14_addr = spirv.mlir.addressof @imp_kernel_kernel_arg_14 : !spirv.ptr<!spirv.struct<(!spirv.rtarray<f64, stride=8> [0])>, StorageBuffer>
      %cst_f64 = spirv.Constant 0.000000e+00 : f64
      %cst_f64_0 = spirv.Constant -1.000000e+00 : f64
      %cst2_i32 = spirv.Constant 2 : i32
      %cst3_i32 = spirv.Constant 3 : i32
      %cst128_i64 = spirv.Constant 128 : i64
      %cst_f64_1 = spirv.Constant 0.16666666666666666 : f64
      %cst8_i64 = spirv.Constant 8 : i64
      %cst7_i64 = spirv.Constant 7 : i64
      %cst_f64_2 = spirv.Constant 0.94693064563528107 : f64
      %cst6_i64 = spirv.Constant 6 : i64
      %cst_f64_3 = spirv.Constant 0.026534677182359287 : f64
      %cst5_i64 = spirv.Constant 5 : i64
      %cst_f64_4 = spirv.Constant 0.94693064563528118 : f64
      %cst4_i64 = spirv.Constant 4 : i64
      %cst_f64_5 = spirv.Constant 0.026534677182359245 : f64
      %cst3_i64 = spirv.Constant 3 : i64
      %cst_f64_6 = spirv.Constant 0.026534677182359141 : f64
      %cst2_i64 = spirv.Constant 2 : i64
      %cst_f64_7 = spirv.Constant 0.026534677182359447 : f64
      %cst1_i64 = spirv.Constant 1 : i64
      %cst_f64_8 = spirv.Constant 0.026534677182359634 : f64
      %cst0_i64 = spirv.Constant 0 : i64
      %cst_f64_9 = spirv.Constant 0.94693064563528151 : f64
      %__builtin__WorkgroupId___addr = spirv.mlir.addressof @__builtin__WorkgroupId__ : !spirv.ptr<vector<3xi32>, Input>
      %2 = spirv.Load "Input" %__builtin__WorkgroupId___addr : vector<3xi32>
      %3 = spirv.CompositeExtract %2[0 : i32] : vector<3xi32>
      %4 = spirv.UConvert %3 : i32 to i64
      %__builtin__LocalInvocationId___addr = spirv.mlir.addressof @__builtin__LocalInvocationId__ : !spirv.ptr<vector<3xi32>, Input>
      %5 = spirv.Load "Input" %__builtin__LocalInvocationId___addr : vector<3xi32>
      %6 = spirv.CompositeExtract %5[0 : i32] : vector<3xi32>
      %7 = spirv.UConvert %6 : i32 to i64
      %8 = spirv.Variable : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>
      %9 = spirv.Variable : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>
      %10 = spirv.Variable : !spirv.ptr<!spirv.struct<(!spirv.array<9 x f64>)>, Function>
      %cst0_i64_10 = spirv.Constant 0 : i64
      %cst0_i64_11 = spirv.Constant 0 : i64
      %cst1_i64_12 = spirv.Constant 1 : i64
      %11 = spirv.AccessChain %10[%cst0_i64_10, %cst0_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<9 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %11, %cst_f64_9 : f64
      %cst0_i64_13 = spirv.Constant 0 : i64
      %cst0_i64_14 = spirv.Constant 0 : i64
      %cst1_i64_15 = spirv.Constant 1 : i64
      %12 = spirv.AccessChain %10[%cst0_i64_13, %cst1_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<9 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %12, %cst_f64_8 : f64
      %cst0_i64_16 = spirv.Constant 0 : i64
      %cst0_i64_17 = spirv.Constant 0 : i64
      %cst1_i64_18 = spirv.Constant 1 : i64
      %13 = spirv.AccessChain %10[%cst0_i64_16, %cst2_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<9 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %13, %cst_f64_7 : f64
      %cst0_i64_19 = spirv.Constant 0 : i64
      %cst0_i64_20 = spirv.Constant 0 : i64
      %cst1_i64_21 = spirv.Constant 1 : i64
      %14 = spirv.AccessChain %10[%cst0_i64_19, %cst3_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<9 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %14, %cst_f64_6 : f64
      %cst0_i64_22 = spirv.Constant 0 : i64
      %cst0_i64_23 = spirv.Constant 0 : i64
      %cst1_i64_24 = spirv.Constant 1 : i64
      %15 = spirv.AccessChain %10[%cst0_i64_22, %cst4_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<9 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %15, %cst_f64_5 : f64
      %cst0_i64_25 = spirv.Constant 0 : i64
      %cst0_i64_26 = spirv.Constant 0 : i64
      %cst1_i64_27 = spirv.Constant 1 : i64
      %16 = spirv.AccessChain %10[%cst0_i64_25, %cst5_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<9 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %16, %cst_f64_4 : f64
      %cst0_i64_28 = spirv.Constant 0 : i64
      %cst0_i64_29 = spirv.Constant 0 : i64
      %cst1_i64_30 = spirv.Constant 1 : i64
      %17 = spirv.AccessChain %10[%cst0_i64_28, %cst6_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<9 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %17, %cst_f64_3 : f64
      %cst0_i64_31 = spirv.Constant 0 : i64
      %cst0_i64_32 = spirv.Constant 0 : i64
      %cst1_i64_33 = spirv.Constant 1 : i64
      %18 = spirv.AccessChain %10[%cst0_i64_31, %cst7_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<9 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %18, %cst_f64_2 : f64
      %cst0_i64_34 = spirv.Constant 0 : i64
      %cst0_i64_35 = spirv.Constant 0 : i64
      %cst1_i64_36 = spirv.Constant 1 : i64
      %19 = spirv.AccessChain %10[%cst0_i64_34, %cst8_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<9 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %19, %cst_f64_3 : f64
      %20 = spirv.Variable : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>
      %21 = spirv.Variable : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>
      %cst0_i64_37 = spirv.Constant 0 : i64
      %cst0_i64_38 = spirv.Constant 0 : i64
      %cst1_i64_39 = spirv.Constant 1 : i64
      %22 = spirv.AccessChain %21[%cst0_i64_37, %cst0_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %22, %cst_f64_3 : f64
      %cst0_i64_40 = spirv.Constant 0 : i64
      %cst0_i64_41 = spirv.Constant 0 : i64
      %cst1_i64_42 = spirv.Constant 1 : i64
      %23 = spirv.AccessChain %21[%cst0_i64_40, %cst1_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %23, %cst_f64_2 : f64
      %cst0_i64_43 = spirv.Constant 0 : i64
      %cst0_i64_44 = spirv.Constant 0 : i64
      %cst1_i64_45 = spirv.Constant 1 : i64
      %24 = spirv.AccessChain %21[%cst0_i64_43, %cst2_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %24, %cst_f64_3 : f64
      %25 = spirv.Variable : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>
      %cst0_i64_46 = spirv.Constant 0 : i64
      %cst0_i64_47 = spirv.Constant 0 : i64
      %cst1_i64_48 = spirv.Constant 1 : i64
      %26 = spirv.AccessChain %25[%cst0_i64_46, %cst0_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %26, %cst_f64_6 : f64
      %cst0_i64_49 = spirv.Constant 0 : i64
      %cst0_i64_50 = spirv.Constant 0 : i64
      %cst1_i64_51 = spirv.Constant 1 : i64
      %27 = spirv.AccessChain %25[%cst0_i64_49, %cst1_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %27, %cst_f64_5 : f64
      %cst0_i64_52 = spirv.Constant 0 : i64
      %cst0_i64_53 = spirv.Constant 0 : i64
      %cst1_i64_54 = spirv.Constant 1 : i64
      %28 = spirv.AccessChain %25[%cst0_i64_52, %cst2_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %28, %cst_f64_4 : f64
      %29 = spirv.Variable : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>
      %cst0_i64_55 = spirv.Constant 0 : i64
      %cst0_i64_56 = spirv.Constant 0 : i64
      %cst1_i64_57 = spirv.Constant 1 : i64
      %30 = spirv.AccessChain %29[%cst0_i64_55, %cst0_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %30, %cst_f64_9 : f64
      %cst0_i64_58 = spirv.Constant 0 : i64
      %cst0_i64_59 = spirv.Constant 0 : i64
      %cst1_i64_60 = spirv.Constant 1 : i64
      %31 = spirv.AccessChain %29[%cst0_i64_58, %cst1_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %31, %cst_f64_8 : f64
      %cst0_i64_61 = spirv.Constant 0 : i64
      %cst0_i64_62 = spirv.Constant 0 : i64
      %cst1_i64_63 = spirv.Constant 1 : i64
      %32 = spirv.AccessChain %29[%cst0_i64_61, %cst2_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %32, %cst_f64_7 : f64
      %33 = spirv.Variable : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>
      %cst0_i64_64 = spirv.Constant 0 : i64
      %cst0_i64_65 = spirv.Constant 0 : i64
      %cst1_i64_66 = spirv.Constant 1 : i64
      %34 = spirv.AccessChain %33[%cst0_i64_64, %cst0_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %34, %cst_f64_1 : f64
      %cst0_i64_67 = spirv.Constant 0 : i64
      %cst0_i64_68 = spirv.Constant 0 : i64
      %cst1_i64_69 = spirv.Constant 1 : i64
      %35 = spirv.AccessChain %33[%cst0_i64_67, %cst1_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %35, %cst_f64_1 : f64
      %cst0_i64_70 = spirv.Constant 0 : i64
      %cst0_i64_71 = spirv.Constant 0 : i64
      %cst1_i64_72 = spirv.Constant 1 : i64
      %36 = spirv.AccessChain %33[%cst0_i64_70, %cst2_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
      spirv.Store "Function" %36, %cst_f64_1 : f64
      %37 = spirv.Variable : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>
      %38 = spirv.Variable : !spirv.ptr<!spirv.struct<(!spirv.array<6 x f64>)>, Function>
      %39 = spirv.Variable : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>
      %40 = spirv.Variable : !spirv.ptr<!spirv.struct<(!spirv.array<6 x f64>)>, Function>
      %41 = spirv.Variable : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>
      %42 = spirv.IMul %4, %cst128_i64 : i64
      %43 = spirv.IAdd %42, %7 : i64
      %44 = spirv.ULessThan %43, %1 : i64
      spirv.mlir.selection {
        spirv.BranchConditional %44, ^bb1, ^bb2
      ^bb1:  // pred: ^bb0
        %45 = spirv.IMul %43, %cst3_i64 : i64
        %46 = spirv.IMul %43, %cst7_i64 : i64
        %47 = spirv.IAdd %46, %cst6_i64 : i64
        %cst0_i64_73 = spirv.Constant 0 : i64
        %cst0_i64_74 = spirv.Constant 0 : i64
        %cst1_i64_75 = spirv.Constant 1 : i64
        %48 = spirv.AccessChain %imp_kernel_kernel_arg_1_addr[%cst0_i64_73, %47] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<i32, StorageBuffer>
        %49 = spirv.Load "StorageBuffer" %48 : i32
        %50 = spirv.IMul %49, %cst3_i32 : i32
        spirv.mlir.loop {
          spirv.Branch ^bb1(%cst0_i64 : i64)
        ^bb1(%74: i64):  // 2 preds: ^bb0, ^bb2
          %75 = spirv.SLessThan %74, %cst3_i64 : i64
          spirv.BranchConditional %75, ^bb2, ^bb3
        ^bb2:  // pred: ^bb1
          %cst0_i64_94 = spirv.Constant 0 : i64
          %cst0_i64_95 = spirv.Constant 0 : i64
          %cst1_i64_96 = spirv.Constant 1 : i64
          %76 = spirv.AccessChain %imp_kernel_kernel_arg_2_addr[%cst0_i64_94, %43] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<i32, StorageBuffer>
          %77 = spirv.Load "StorageBuffer" %76 : i32
          %78 = spirv.SConvert %77 : i32 to i64
          %cst0_i64_97 = spirv.Constant 0 : i64
          %cst0_i64_98 = spirv.Constant 0 : i64
          %cst1_i64_99 = spirv.Constant 1 : i64
          %79 = spirv.AccessChain %imp_kernel_kernel_arg_3_addr[%cst0_i64_97, %78] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<i32, StorageBuffer>
          %80 = spirv.Load "StorageBuffer" %79 : i32
          %81 = spirv.SConvert %80 : i32 to i64
          %cst0_i64_100 = spirv.Constant 0 : i64
          %cst0_i64_101 = spirv.Constant 0 : i64
          %cst1_i64_102 = spirv.Constant 1 : i64
          %82 = spirv.AccessChain %imp_kernel_kernel_arg_4_addr[%cst0_i64_100, %81] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<i32, StorageBuffer>
          %83 = spirv.Load "StorageBuffer" %82 : i32
          %84 = spirv.SConvert %50 : i32 to i64
          %85 = spirv.IAdd %84, %74 : i64
          %cst0_i64_103 = spirv.Constant 0 : i64
          %cst0_i64_104 = spirv.Constant 0 : i64
          %cst1_i64_105 = spirv.Constant 1 : i64
          %86 = spirv.AccessChain %imp_kernel_kernel_arg_5_addr[%cst0_i64_103, %85] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<i32, StorageBuffer>
          %87 = spirv.Load "StorageBuffer" %86 : i32
          %88 = spirv.IAdd %83, %87 : i32
          %89 = spirv.SConvert %88 : i32 to i64
          %cst0_i64_106 = spirv.Constant 0 : i64
          %cst0_i64_107 = spirv.Constant 0 : i64
          %cst1_i64_108 = spirv.Constant 1 : i64
          %90 = spirv.AccessChain %imp_kernel_kernel_arg_6_addr[%cst0_i64_106, %89] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<f64, stride=8> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<f64, StorageBuffer>
          %91 = spirv.Load "StorageBuffer" %90 : f64
          %cst0_i64_109 = spirv.Constant 0 : i64
          %cst0_i64_110 = spirv.Constant 0 : i64
          %cst1_i64_111 = spirv.Constant 1 : i64
          %92 = spirv.AccessChain %41[%cst0_i64_109, %74] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
          spirv.Store "Function" %92, %91 : f64
          %93 = spirv.IAdd %74, %cst1_i64 : i64
          spirv.Branch ^bb1(%93 : i64)
        ^bb3:  // pred: ^bb1
          spirv.mlir.merge
        }
        spirv.mlir.loop {
          spirv.Branch ^bb1(%cst0_i64 : i64)
        ^bb1(%74: i64):  // 2 preds: ^bb0, ^bb2
          %75 = spirv.SLessThan %74, %cst3_i64 : i64
          spirv.BranchConditional %75, ^bb2, ^bb3
        ^bb2:  // pred: ^bb1
          %76 = spirv.IAdd %45, %74 : i64
          %cst0_i64_94 = spirv.Constant 0 : i64
          %cst0_i64_95 = spirv.Constant 0 : i64
          %cst1_i64_96 = spirv.Constant 1 : i64
          %77 = spirv.AccessChain %imp_kernel_kernel_arg_7_addr[%cst0_i64_94, %76] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<i32, StorageBuffer>
          %78 = spirv.Load "StorageBuffer" %77 : i32
          %79 = spirv.SConvert %78 : i32 to i64
          %cst0_i64_97 = spirv.Constant 0 : i64
          %cst0_i64_98 = spirv.Constant 0 : i64
          %cst1_i64_99 = spirv.Constant 1 : i64
          %80 = spirv.AccessChain %imp_kernel_kernel_arg_8_addr[%cst0_i64_97, %79] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<i32, StorageBuffer>
          %81 = spirv.Load "StorageBuffer" %80 : i32
          %82 = spirv.SConvert %81 : i32 to i64
          %cst0_i64_100 = spirv.Constant 0 : i64
          %cst0_i64_101 = spirv.Constant 0 : i64
          %cst1_i64_102 = spirv.Constant 1 : i64
          %83 = spirv.AccessChain %imp_kernel_kernel_arg_9_addr[%cst0_i64_100, %82] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<i32, StorageBuffer>
          %84 = spirv.Load "StorageBuffer" %83 : i32
          %85 = spirv.IAdd %46, %74 : i64
          %cst0_i64_103 = spirv.Constant 0 : i64
          %cst0_i64_104 = spirv.Constant 0 : i64
          %cst1_i64_105 = spirv.Constant 1 : i64
          %86 = spirv.AccessChain %imp_kernel_kernel_arg_1_addr[%cst0_i64_103, %85] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<i32, StorageBuffer>
          %87 = spirv.Load "StorageBuffer" %86 : i32
          %88 = spirv.SConvert %87 : i32 to i64
          %cst0_i64_106 = spirv.Constant 0 : i64
          %cst0_i64_107 = spirv.Constant 0 : i64
          %cst1_i64_108 = spirv.Constant 1 : i64
          %89 = spirv.AccessChain %imp_kernel_kernel_arg_10_addr[%cst0_i64_106, %88] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<i32, StorageBuffer>
          %90 = spirv.Load "StorageBuffer" %89 : i32
          %91 = spirv.IMul %90, %cst2_i32 : i32
          %92 = spirv.IAdd %84, %91 : i32
          spirv.mlir.loop {
            spirv.Branch ^bb1(%cst0_i64 : i64)
          ^bb1(%94: i64):  // 2 preds: ^bb0, ^bb2
            %95 = spirv.SLessThan %94, %cst2_i64 : i64
            spirv.BranchConditional %95, ^bb2, ^bb3
          ^bb2:  // pred: ^bb1
            %96 = spirv.IMul %74, %cst2_i64 : i64
            %97 = spirv.IAdd %96, %94 : i64
            %98 = spirv.SConvert %92 : i32 to i64
            %99 = spirv.IAdd %98, %94 : i64
            %cst0_i64_109 = spirv.Constant 0 : i64
            %cst0_i64_110 = spirv.Constant 0 : i64
            %cst1_i64_111 = spirv.Constant 1 : i64
            %100 = spirv.AccessChain %imp_kernel_kernel_arg_11_addr[%cst0_i64_109, %99] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<f64, stride=8> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<f64, StorageBuffer>
            %101 = spirv.Load "StorageBuffer" %100 : f64
            %cst0_i64_112 = spirv.Constant 0 : i64
            %cst0_i64_113 = spirv.Constant 0 : i64
            %cst1_i64_114 = spirv.Constant 1 : i64
            %102 = spirv.AccessChain %40[%cst0_i64_112, %97] : !spirv.ptr<!spirv.struct<(!spirv.array<6 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
            spirv.Store "Function" %102, %101 : f64
            %103 = spirv.IAdd %94, %cst1_i64 : i64
            spirv.Branch ^bb1(%103 : i64)
          ^bb3:  // pred: ^bb1
            spirv.mlir.merge
          }
          %93 = spirv.IAdd %74, %cst1_i64 : i64
          spirv.Branch ^bb1(%93 : i64)
        ^bb3:  // pred: ^bb1
          spirv.mlir.merge
        }
        spirv.mlir.loop {
          spirv.Branch ^bb1(%cst0_i64 : i64)
        ^bb1(%74: i64):  // 2 preds: ^bb0, ^bb2
          %75 = spirv.SLessThan %74, %cst3_i64 : i64
          spirv.BranchConditional %75, ^bb2, ^bb3
        ^bb2:  // pred: ^bb1
          %cst0_i64_94 = spirv.Constant 0 : i64
          %cst0_i64_95 = spirv.Constant 0 : i64
          %cst1_i64_96 = spirv.Constant 1 : i64
          %76 = spirv.AccessChain %imp_kernel_kernel_arg_12_addr[%cst0_i64_94, %74] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<i32, StorageBuffer>
          %77 = spirv.Load "StorageBuffer" %76 : i32
          %78 = spirv.SConvert %77 : i32 to i64
          %cst0_i64_97 = spirv.Constant 0 : i64
          %cst0_i64_98 = spirv.Constant 0 : i64
          %cst1_i64_99 = spirv.Constant 1 : i64
          %79 = spirv.AccessChain %41[%cst0_i64_97, %78] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
          %80 = spirv.Load "Function" %79 : f64
          %cst0_i64_100 = spirv.Constant 0 : i64
          %cst0_i64_101 = spirv.Constant 0 : i64
          %cst1_i64_102 = spirv.Constant 1 : i64
          %81 = spirv.AccessChain %39[%cst0_i64_100, %74] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
          spirv.Store "Function" %81, %80 : f64
          %82 = spirv.IAdd %74, %cst1_i64 : i64
          spirv.Branch ^bb1(%82 : i64)
        ^bb3:  // pred: ^bb1
          spirv.mlir.merge
        }
        spirv.mlir.loop {
          spirv.Branch ^bb1(%cst0_i64 : i64)
        ^bb1(%74: i64):  // 2 preds: ^bb0, ^bb2
          %75 = spirv.SLessThan %74, %cst3_i64 : i64
          spirv.BranchConditional %75, ^bb2, ^bb3
        ^bb2:  // pred: ^bb1
          spirv.mlir.loop {
            spirv.Branch ^bb1(%cst0_i64 : i64)
          ^bb1(%77: i64):  // 2 preds: ^bb0, ^bb2
            %78 = spirv.SLessThan %77, %cst2_i64 : i64
            spirv.BranchConditional %78, ^bb2, ^bb3
          ^bb2:  // pred: ^bb1
            %79 = spirv.IMul %74, %cst2_i64 : i64
            %80 = spirv.IAdd %79, %77 : i64
            %cst0_i64_94 = spirv.Constant 0 : i64
            %cst0_i64_95 = spirv.Constant 0 : i64
            %cst1_i64_96 = spirv.Constant 1 : i64
            %81 = spirv.AccessChain %imp_kernel_kernel_arg_13_addr[%cst0_i64_94, %74] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<i32, StorageBuffer>
            %82 = spirv.Load "StorageBuffer" %81 : i32
            %83 = spirv.IMul %82, %cst2_i32 : i32
            %84 = spirv.SConvert %83 : i32 to i64
            %85 = spirv.IAdd %84, %77 : i64
            %cst0_i64_97 = spirv.Constant 0 : i64
            %cst0_i64_98 = spirv.Constant 0 : i64
            %cst1_i64_99 = spirv.Constant 1 : i64
            %86 = spirv.AccessChain %40[%cst0_i64_97, %85] : !spirv.ptr<!spirv.struct<(!spirv.array<6 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
            %87 = spirv.Load "Function" %86 : f64
            %cst0_i64_100 = spirv.Constant 0 : i64
            %cst0_i64_101 = spirv.Constant 0 : i64
            %cst1_i64_102 = spirv.Constant 1 : i64
            %88 = spirv.AccessChain %38[%cst0_i64_100, %80] : !spirv.ptr<!spirv.struct<(!spirv.array<6 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
            spirv.Store "Function" %88, %87 : f64
            %89 = spirv.IAdd %77, %cst1_i64 : i64
            spirv.Branch ^bb1(%89 : i64)
          ^bb3:  // pred: ^bb1
            spirv.mlir.merge
          }
          %76 = spirv.IAdd %74, %cst1_i64 : i64
          spirv.Branch ^bb1(%76 : i64)
        ^bb3:  // pred: ^bb1
          spirv.mlir.merge
        }
        %cst0_i64_76 = spirv.Constant 0 : i64
        %cst0_i64_77 = spirv.Constant 0 : i64
        %cst1_i64_78 = spirv.Constant 1 : i64
        %51 = spirv.AccessChain %38[%cst0_i64_76, %cst0_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<6 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
        %52 = spirv.Load "Function" %51 : f64
        %53 = spirv.FMul %52, %cst_f64_0 : f64
        %cst0_i64_79 = spirv.Constant 0 : i64
        %cst0_i64_80 = spirv.Constant 0 : i64
        %cst1_i64_81 = spirv.Constant 1 : i64
        %54 = spirv.AccessChain %38[%cst0_i64_79, %cst1_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<6 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
        %55 = spirv.Load "Function" %54 : f64
        %56 = spirv.FMul %55, %cst_f64_0 : f64
        %cst0_i64_82 = spirv.Constant 0 : i64
        %cst0_i64_83 = spirv.Constant 0 : i64
        %cst1_i64_84 = spirv.Constant 1 : i64
        %57 = spirv.AccessChain %38[%cst0_i64_82, %cst2_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<6 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
        %58 = spirv.Load "Function" %57 : f64
        %59 = spirv.FAdd %53, %58 : f64
        %cst0_i64_85 = spirv.Constant 0 : i64
        %cst0_i64_86 = spirv.Constant 0 : i64
        %cst1_i64_87 = spirv.Constant 1 : i64
        %60 = spirv.AccessChain %38[%cst0_i64_85, %cst5_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<6 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
        %61 = spirv.Load "Function" %60 : f64
        %62 = spirv.FAdd %56, %61 : f64
        %63 = spirv.FMul %59, %62 : f64
        %cst0_i64_88 = spirv.Constant 0 : i64
        %cst0_i64_89 = spirv.Constant 0 : i64
        %cst1_i64_90 = spirv.Constant 1 : i64
        %64 = spirv.AccessChain %38[%cst0_i64_88, %cst4_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<6 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
        %65 = spirv.Load "Function" %64 : f64
        %66 = spirv.FAdd %53, %65 : f64
        %cst0_i64_91 = spirv.Constant 0 : i64
        %cst0_i64_92 = spirv.Constant 0 : i64
        %cst1_i64_93 = spirv.Constant 1 : i64
        %67 = spirv.AccessChain %38[%cst0_i64_91, %cst3_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<6 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
        %68 = spirv.Load "Function" %67 : f64
        %69 = spirv.FAdd %56, %68 : f64
        %70 = spirv.FMul %66, %69 : f64
        %71 = spirv.FMul %70, %cst_f64_0 : f64
        %72 = spirv.FAdd %63, %71 : f64
        %73 = spirv.GL.FAbs %72 : f64
        spirv.mlir.loop {
          spirv.Branch ^bb1(%cst0_i64 : i64)
        ^bb1(%74: i64):  // 2 preds: ^bb0, ^bb2
          %75 = spirv.SLessThan %74, %cst3_i64 : i64
          spirv.BranchConditional %75, ^bb2, ^bb3
        ^bb2:  // pred: ^bb1
          %cst0_i64_94 = spirv.Constant 0 : i64
          %cst0_i64_95 = spirv.Constant 0 : i64
          %cst1_i64_96 = spirv.Constant 1 : i64
          %76 = spirv.AccessChain %33[%cst0_i64_94, %74] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
          %77 = spirv.Load "Function" %76 : f64
          %78 = spirv.FMul %77, %73 : f64
          %cst0_i64_97 = spirv.Constant 0 : i64
          %cst0_i64_98 = spirv.Constant 0 : i64
          %cst1_i64_99 = spirv.Constant 1 : i64
          %79 = spirv.AccessChain %29[%cst0_i64_97, %74] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
          %80 = spirv.Load "Function" %79 : f64
          %cst0_i64_100 = spirv.Constant 0 : i64
          %cst0_i64_101 = spirv.Constant 0 : i64
          %cst1_i64_102 = spirv.Constant 1 : i64
          %81 = spirv.AccessChain %39[%cst0_i64_100, %cst0_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
          %82 = spirv.Load "Function" %81 : f64
          %83 = spirv.FMul %80, %82 : f64
          %cst0_i64_103 = spirv.Constant 0 : i64
          %cst0_i64_104 = spirv.Constant 0 : i64
          %cst1_i64_105 = spirv.Constant 1 : i64
          %84 = spirv.AccessChain %25[%cst0_i64_103, %74] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
          %85 = spirv.Load "Function" %84 : f64
          %cst0_i64_106 = spirv.Constant 0 : i64
          %cst0_i64_107 = spirv.Constant 0 : i64
          %cst1_i64_108 = spirv.Constant 1 : i64
          %86 = spirv.AccessChain %39[%cst0_i64_106, %cst1_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
          %87 = spirv.Load "Function" %86 : f64
          %88 = spirv.FMul %85, %87 : f64
          %89 = spirv.FAdd %83, %88 : f64
          %cst0_i64_109 = spirv.Constant 0 : i64
          %cst0_i64_110 = spirv.Constant 0 : i64
          %cst1_i64_111 = spirv.Constant 1 : i64
          %90 = spirv.AccessChain %21[%cst0_i64_109, %74] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
          %91 = spirv.Load "Function" %90 : f64
          %cst0_i64_112 = spirv.Constant 0 : i64
          %cst0_i64_113 = spirv.Constant 0 : i64
          %cst1_i64_114 = spirv.Constant 1 : i64
          %92 = spirv.AccessChain %39[%cst0_i64_112, %cst2_i64] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
          %93 = spirv.Load "Function" %92 : f64
          %94 = spirv.FMul %91, %93 : f64
          %95 = spirv.FAdd %89, %94 : f64
          %96 = spirv.FMul %78, %95 : f64
          %cst0_i64_115 = spirv.Constant 0 : i64
          %cst0_i64_116 = spirv.Constant 0 : i64
          %cst1_i64_117 = spirv.Constant 1 : i64
          %97 = spirv.AccessChain %37[%cst0_i64_115, %74] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
          spirv.Store "Function" %97, %96 : f64
          %98 = spirv.IAdd %74, %cst1_i64 : i64
          spirv.Branch ^bb1(%98 : i64)
        ^bb3:  // pred: ^bb1
          spirv.mlir.merge
        }
        spirv.mlir.loop {
          spirv.Branch ^bb1(%cst0_i64 : i64)
        ^bb1(%74: i64):  // 2 preds: ^bb0, ^bb2
          %75 = spirv.SLessThan %74, %cst3_i64 : i64
          spirv.BranchConditional %75, ^bb2, ^bb3
        ^bb2:  // pred: ^bb1
          %cst0_i64_94 = spirv.Constant 0 : i64
          %cst0_i64_95 = spirv.Constant 0 : i64
          %cst1_i64_96 = spirv.Constant 1 : i64
          %76 = spirv.AccessChain %20[%cst0_i64_94, %74] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
          spirv.Store "Function" %76, %cst_f64 : f64
          %77 = spirv.IAdd %74, %cst1_i64 : i64
          spirv.Branch ^bb1(%77 : i64)
        ^bb3:  // pred: ^bb1
          spirv.mlir.merge
        }
        spirv.mlir.loop {
          spirv.Branch ^bb1(%cst0_i64 : i64)
        ^bb1(%74: i64):  // 2 preds: ^bb0, ^bb2
          %75 = spirv.SLessThan %74, %cst3_i64 : i64
          spirv.BranchConditional %75, ^bb2, ^bb3
        ^bb2:  // pred: ^bb1
          %76 = spirv.Variable : !spirv.ptr<f64, Function>
          spirv.mlir.loop {
            spirv.Branch ^bb1(%cst0_i64, %cst_f64 : i64, f64)
          ^bb1(%83: i64, %84: f64):  // 2 preds: ^bb0, ^bb2
            %85 = spirv.SLessThan %83, %cst3_i64 : i64
            spirv.BranchConditional %85, ^bb2, ^bb3
          ^bb2:  // pred: ^bb1
            %86 = spirv.IMul %74, %cst3_i64 : i64
            %87 = spirv.IAdd %86, %83 : i64
            %cst0_i64_100 = spirv.Constant 0 : i64
            %cst0_i64_101 = spirv.Constant 0 : i64
            %cst1_i64_102 = spirv.Constant 1 : i64
            %88 = spirv.AccessChain %10[%cst0_i64_100, %87] : !spirv.ptr<!spirv.struct<(!spirv.array<9 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
            %89 = spirv.Load "Function" %88 : f64
            %cst0_i64_103 = spirv.Constant 0 : i64
            %cst0_i64_104 = spirv.Constant 0 : i64
            %cst1_i64_105 = spirv.Constant 1 : i64
            %90 = spirv.AccessChain %37[%cst0_i64_103, %83] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
            %91 = spirv.Load "Function" %90 : f64
            %92 = spirv.FMul %89, %91 : f64
            %93 = spirv.FAdd %84, %92 : f64
            spirv.Store "Function" %76, %93 : f64
            %94 = spirv.IAdd %83, %cst1_i64 : i64
            spirv.Branch ^bb1(%94, %93 : i64, f64)
          ^bb3:  // pred: ^bb1
            spirv.mlir.merge
          }
          %77 = spirv.Load "Function" %76 : f64
          %cst0_i64_94 = spirv.Constant 0 : i64
          %cst0_i64_95 = spirv.Constant 0 : i64
          %cst1_i64_96 = spirv.Constant 1 : i64
          %78 = spirv.AccessChain %20[%cst0_i64_94, %74] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
          %79 = spirv.Load "Function" %78 : f64
          %80 = spirv.FAdd %79, %77 : f64
          %cst0_i64_97 = spirv.Constant 0 : i64
          %cst0_i64_98 = spirv.Constant 0 : i64
          %cst1_i64_99 = spirv.Constant 1 : i64
          %81 = spirv.AccessChain %20[%cst0_i64_97, %74] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
          spirv.Store "Function" %81, %80 : f64
          %82 = spirv.IAdd %74, %cst1_i64 : i64
          spirv.Branch ^bb1(%82 : i64)
        ^bb3:  // pred: ^bb1
          spirv.mlir.merge
        }
        spirv.mlir.loop {
          spirv.Branch ^bb1(%cst0_i64 : i64)
        ^bb1(%74: i64):  // 2 preds: ^bb0, ^bb2
          %75 = spirv.SLessThan %74, %cst3_i64 : i64
          spirv.BranchConditional %75, ^bb2, ^bb3
        ^bb2:  // pred: ^bb1
          %cst0_i64_94 = spirv.Constant 0 : i64
          %cst0_i64_95 = spirv.Constant 0 : i64
          %cst1_i64_96 = spirv.Constant 1 : i64
          %76 = spirv.AccessChain %imp_kernel_kernel_arg_12_addr[%cst0_i64_94, %74] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<i32, StorageBuffer>
          %77 = spirv.Load "StorageBuffer" %76 : i32
          %78 = spirv.SConvert %77 : i32 to i64
          %cst0_i64_97 = spirv.Constant 0 : i64
          %cst0_i64_98 = spirv.Constant 0 : i64
          %cst1_i64_99 = spirv.Constant 1 : i64
          %79 = spirv.AccessChain %20[%cst0_i64_97, %74] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
          %80 = spirv.Load "Function" %79 : f64
          %cst0_i64_100 = spirv.Constant 0 : i64
          %cst0_i64_101 = spirv.Constant 0 : i64
          %cst1_i64_102 = spirv.Constant 1 : i64
          %81 = spirv.AccessChain %9[%cst0_i64_100, %78] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
          spirv.Store "Function" %81, %80 : f64
          %82 = spirv.IAdd %74, %cst1_i64 : i64
          spirv.Branch ^bb1(%82 : i64)
        ^bb3:  // pred: ^bb1
          spirv.mlir.merge
        }
        spirv.mlir.loop {
          spirv.Branch ^bb1(%cst0_i64 : i64)
        ^bb1(%74: i64):  // 2 preds: ^bb0, ^bb2
          %75 = spirv.SLessThan %74, %cst3_i64 : i64
          spirv.BranchConditional %75, ^bb2, ^bb3
        ^bb2:  // pred: ^bb1
          %cst0_i64_94 = spirv.Constant 0 : i64
          %cst0_i64_95 = spirv.Constant 0 : i64
          %cst1_i64_96 = spirv.Constant 1 : i64
          %76 = spirv.AccessChain %9[%cst0_i64_94, %74] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
          %77 = spirv.Load "Function" %76 : f64
          %cst0_i64_97 = spirv.Constant 0 : i64
          %cst0_i64_98 = spirv.Constant 0 : i64
          %cst1_i64_99 = spirv.Constant 1 : i64
          %78 = spirv.AccessChain %8[%cst0_i64_97, %74] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
          spirv.Store "Function" %78, %77 : f64
          %79 = spirv.IAdd %74, %cst1_i64 : i64
          spirv.Branch ^bb1(%79 : i64)
        ^bb3:  // pred: ^bb1
          spirv.mlir.merge
        }
        spirv.mlir.loop {
          spirv.Branch ^bb1(%cst0_i64 : i64)
        ^bb1(%74: i64):  // 2 preds: ^bb0, ^bb2
          %75 = spirv.SLessThan %74, %cst3_i64 : i64
          spirv.BranchConditional %75, ^bb2, ^bb3
        ^bb2:  // pred: ^bb1
          %cst0_i64_94 = spirv.Constant 0 : i64
          %cst0_i64_95 = spirv.Constant 0 : i64
          %cst1_i64_96 = spirv.Constant 1 : i64
          %76 = spirv.AccessChain %imp_kernel_kernel_arg_2_addr[%cst0_i64_94, %43] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<i32, StorageBuffer>
          %77 = spirv.Load "StorageBuffer" %76 : i32
          %78 = spirv.SConvert %77 : i32 to i64
          %cst0_i64_97 = spirv.Constant 0 : i64
          %cst0_i64_98 = spirv.Constant 0 : i64
          %cst1_i64_99 = spirv.Constant 1 : i64
          %79 = spirv.AccessChain %imp_kernel_kernel_arg_3_addr[%cst0_i64_97, %78] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<i32, StorageBuffer>
          %80 = spirv.Load "StorageBuffer" %79 : i32
          %81 = spirv.SConvert %80 : i32 to i64
          %cst0_i64_100 = spirv.Constant 0 : i64
          %cst0_i64_101 = spirv.Constant 0 : i64
          %cst1_i64_102 = spirv.Constant 1 : i64
          %82 = spirv.AccessChain %imp_kernel_kernel_arg_4_addr[%cst0_i64_100, %81] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<i32, StorageBuffer>
          %83 = spirv.Load "StorageBuffer" %82 : i32
          %84 = spirv.SConvert %50 : i32 to i64
          %85 = spirv.IAdd %84, %74 : i64
          %cst0_i64_103 = spirv.Constant 0 : i64
          %cst0_i64_104 = spirv.Constant 0 : i64
          %cst1_i64_105 = spirv.Constant 1 : i64
          %86 = spirv.AccessChain %imp_kernel_kernel_arg_5_addr[%cst0_i64_103, %85] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<i32, stride=4> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<i32, StorageBuffer>
          %87 = spirv.Load "StorageBuffer" %86 : i32
          %88 = spirv.IAdd %83, %87 : i32
          %89 = spirv.SConvert %88 : i32 to i64
          %cst0_i64_106 = spirv.Constant 0 : i64
          %cst0_i64_107 = spirv.Constant 0 : i64
          %cst1_i64_108 = spirv.Constant 1 : i64
          %90 = spirv.AccessChain %8[%cst0_i64_106, %74] : !spirv.ptr<!spirv.struct<(!spirv.array<3 x f64>)>, Function>, i64, i64 -> !spirv.ptr<f64, Function>
          %91 = spirv.Load "Function" %90 : f64
          %cst0_i64_109 = spirv.Constant 0 : i64
          %cst0_i64_110 = spirv.Constant 0 : i64
          %cst1_i64_111 = spirv.Constant 1 : i64
          %92 = spirv.AccessChain %imp_kernel_kernel_arg_14_addr[%cst0_i64_109, %89] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<f64, stride=8> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<f64, StorageBuffer>
          %93 = spirv.Load "StorageBuffer" %92 : f64
          %94 = spirv.FAdd %93, %91 : f64
          %cst0_i64_112 = spirv.Constant 0 : i64
          %cst0_i64_113 = spirv.Constant 0 : i64
          %cst1_i64_114 = spirv.Constant 1 : i64
          %95 = spirv.AccessChain %imp_kernel_kernel_arg_14_addr[%cst0_i64_112, %89] : !spirv.ptr<!spirv.struct<(!spirv.rtarray<f64, stride=8> [0])>, StorageBuffer>, i64, i64 -> !spirv.ptr<f64, StorageBuffer>
          spirv.Store "StorageBuffer" %95, %94 : f64
          %96 = spirv.IAdd %74, %cst1_i64 : i64
          spirv.Branch ^bb1(%96 : i64)
        ^bb3:  // pred: ^bb1
          spirv.mlir.merge
        }
        spirv.Branch ^bb2
      ^bb2:  // 2 preds: ^bb0, ^bb1
        spirv.mlir.merge
      }
      spirv.Return
    }
    spirv.EntryPoint "GLCompute" @imp_kernel_kernel, @__builtin__WorkgroupId__, @__builtin__LocalInvocationId__
    spirv.ExecutionMode @imp_kernel_kernel "LocalSize", 128, 1, 1
  }
  gpu.module @imp_kernel_kernel [#spirv.target_env<#spirv.vce<v1.3, [Shader, Int64, Float64], [SPV_KHR_storage_buffer_storage_class]>, #spirv.resource_limits<>>] {
    gpu.func @imp_kernel_kernel(%arg0: index, %arg1: memref<?xi32>, %arg2: memref<?xi32>, %arg3: memref<?xi32>, %arg4: memref<?xi32>, %arg5: memref<?xi32>, %arg6: memref<?xf64>, %arg7: memref<?xi32>, %arg8: memref<?xi32>, %arg9: memref<?xi32>, %arg10: memref<?xi32>, %arg11: memref<?xf64>, %arg12: memref<?xi32>, %arg13: memref<?xi32>, %arg14: memref<?xf64>) kernel attributes {known_block_size = array<i32: 128, 1, 1>, spirv.entry_point_abi = #spirv.entry_point_abi<workgroup_size = [128, 1, 1]>} {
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
        %24 = spirv.GL.FAbs %23 : f64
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

