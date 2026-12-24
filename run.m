#import <Foundation/Foundation.h>  // basic types
#include <stdio.h>
#import <Metal/Metal.h>  // GPU API

// compile with clang -fobjc-arc -framework Foundation -framework Metal run.m -o run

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

        // The GPU kernel declares 15 buffer arguments
        id<MTLBuffer> bufs[15];

        for (int k = 0; k < 15; k++) {
            NSString *path = [NSString stringWithFormat:@"device_buffs/buf%d.bin", k];
            NSData *data = [NSData dataWithContentsOfFile:path];
            // ----
            // NSData is a block of bytes object
            // data is a pointer to this object
            // data.bytes is a pointer to the bytes
            // data.length is the number of bytes
            // ----
            // If the path doesn't exist, data becomes a "pointer to nothing"
            if (data == nil) {
                printf("%s\n", path.UTF8String);
                return 1;
            }
            bufs[k] = [dev newBufferWithBytes:data.bytes length:data.length options:MTLResourceStorageModeShared];
        }

        // Get the number of cells from the first buffer
        // This also corresponds to the number of threads we need
        // ----
        // bufs[0].contents returns the addres of the first byte of buffer 0
        // as a pointer of unknown type (void *)
        // cast that pointer to type uint54_t 
        // deference it with *
        uint64_t n = *(uint64_t *)bufs[0].contents;
        
        
        // bind buffers to the kernel argument slots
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
        float *out = (float *)bufs[14].contents; // view buffer 14's memory as floats
        int n_vals = bufs[14].length / sizeof(float);
        for (int i = 0; i < n_vals; i++) {
            printf("%f\n", out[i]);
        }

    }

    return 0;
}