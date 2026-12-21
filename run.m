#import <Foundation/Foundation.h>  // basic types
#include <stdio.h>
#import <Metal/Metal.h>  // GPU API

int main(int argc, const char *argv[]) {
    @autoreleasepool {
        // Get the GPU device
        id<MTLDevice> dev = MTLCreateSystemDefaultDevice();
        printf("%s\n", dev.name.UTF8String);


        // kernel -> library (compiled MSL source)
        // First read the MSL source text
        NSError *error = nil;
        NSString *src = [NSString stringWithContentsOfFile:@(argv[1]) encoding:NSUTF8StringEncoding error:&error];

        // Compile the MSL kernel
        MTLCompileOptions *opt = [MTLCompileOptions new];
        opt.languageVersion = MTLLanguageVersion3_0; // must match the version the MSL was built with from SPIR-V
        id<MTLLibrary> lib = [dev newLibraryWithSource:src options:opt error:&error];

        // kernel -> function (extract specific function we want to run)
        id<MTLFunction> fn = [lib newFunctionWithName:@"imp_kernel_kernel"]; // the name of the kernel function

        // get the compilation pipeline for this specific device
        id<MTLComputePipelineState> ps = [dev newComputePipelineStateWithFunction:fn error:&error];

        id<MTLCommandQueue> queue = [dev newCommandQueue]; // work waiting to run on the GPU
        id<MTLCommandBuffer> cmd = [queue commandBuffer]; // one batch of work to send to the GPU
        id<MTLComputeCommandEncoder> enc = [cmd computeCommandEncoder]; // the obj that writes the compute commands into the cmd buffer

        // The kernel declares 15 buffer arguments
        // In a real context, read them from a file written by Python (named after buffer index so we can match them)
        id<MTLBuffer> bufs[15];
        // first buffer holds the number of cells
        uint64_t n = 0;
        bufs[0] = [dev newBufferWithBytes:&n length:sizeof(n) options:MTLResourceStorageModeShared];

        // create empty buffers for the remaining arguments
        for (int i = 1; i < 15; i++) {
            bufs[i] = [dev newBufferWithLength:64 options:MTLResourceStorageModeShared];
        }

        float *out = (float *)bufs[14].contents;
        int n_vals = bufs[14].length / sizeof(float); // how many floats fit in this buffer
        for (int i = 0; i < n_vals; i++) {
            out[i] = 1.5f;
            // *(out + i) = 1.5f;
        }
        
        // bind buffers to the kernel argument slots
        // this is what fills [buffer(i)] in the kernel
        for (int i = 0; i < 15; i++) {
            [enc setBuffer:bufs[i] offset:0 atIndex:i];
        }

        // Record the launch;
        // record which kernel to run
        [enc setComputePipelineState:ps];

        // launch threads
        NSUInteger nblocks = MAX((n + 127)/128, 1);
        [enc dispatchThreadgroups:MTLSizeMake(nblocks, 1, 1) threadsPerThreadgroup:MTLSizeMake(128, 1, 1)];

        // done recording
        [enc endEncoding];

        // run
        [cmd commit];
        [cmd waitUntilCompleted];
        
        if (cmd.status == MTLCommandBufferStatusCompleted) {
            printf("%s\n", "completed");
        } else {
            printf("%s\n", cmd.error.localizedDescription.UTF8String);
        }

        // Check results
        for (int i = 0; i < n_vals; i++) {
            printf("%f\n", out[i]);
        }

    }

    return 0;
}