#pragma clang diagnostic ignored "-Wunused-variable"
#pragma clang diagnostic ignored "-Wmissing-prototypes"
#pragma clang diagnostic ignored "-Wmissing-braces"

#include <metal_stdlib>
#include <simd/simd.h>
#include <metal_atomic>

using namespace metal;

template<typename T, uint Num>
struct spvUnsafeArray
{
    T elements[Num ? Num : 1];
    
    thread T& operator [] (size_t pos) thread
    {
        return elements[pos];
    }
    constexpr const thread T& operator [] (size_t pos) const thread
    {
        return elements[pos];
    }
    
    device T& operator [] (size_t pos) device
    {
        return elements[pos];
    }
    constexpr const device T& operator [] (size_t pos) const device
    {
        return elements[pos];
    }
    
    constexpr const constant T& operator [] (size_t pos) const constant
    {
        return elements[pos];
    }
    
    threadgroup T& operator [] (size_t pos) threadgroup
    {
        return elements[pos];
    }
    constexpr const threadgroup T& operator [] (size_t pos) const threadgroup
    {
        return elements[pos];
    }
};

struct _7
{
    ulong _m0;
};

struct _11
{
    uint _m0[1];
};

struct _19
{
    float _m0[1];
};

struct _40
{
    spvUnsafeArray<float, 3> _m0;
};

struct _46
{
    spvUnsafeArray<float, 9> _m0;
};

struct _57
{
    spvUnsafeArray<float, 6> _m0;
};

kernel void imp_kernel_kernel(device _7& imp_kernel_kernel_arg_0 [[buffer(0)]], device _11& imp_kernel_kernel_arg_1 [[buffer(1)]], device _11& imp_kernel_kernel_arg_2 [[buffer(2)]], device _11& imp_kernel_kernel_arg_3 [[buffer(3)]], device _11& imp_kernel_kernel_arg_4 [[buffer(4)]], device _11& imp_kernel_kernel_arg_5 [[buffer(5)]], device _19& imp_kernel_kernel_arg_6 [[buffer(6)]], device _11& imp_kernel_kernel_arg_7 [[buffer(7)]], device _11& imp_kernel_kernel_arg_8 [[buffer(8)]], device _11& imp_kernel_kernel_arg_9 [[buffer(9)]], device _11& imp_kernel_kernel_arg_10 [[buffer(10)]], device _19& imp_kernel_kernel_arg_11 [[buffer(11)]], device _11& imp_kernel_kernel_arg_12 [[buffer(12)]], device _11& imp_kernel_kernel_arg_13 [[buffer(13)]], device _19& imp_kernel_kernel_arg_14 [[buffer(14)]], uint3 gl_LocalInvocationID [[thread_position_in_threadgroup]], uint3 gl_WorkGroupID [[threadgroup_position_in_grid]])
{
    _46 _49;
    _49._m0[0ul] = 0.9469306468963623046875;
    _49._m0[1ul] = 0.02653467655181884765625;
    _49._m0[2ul] = 0.02653467655181884765625;
    _49._m0[3ul] = 0.02653467655181884765625;
    _49._m0[4ul] = 0.02653467655181884765625;
    _49._m0[5ul] = 0.9469306468963623046875;
    _49._m0[6ul] = 0.02653467655181884765625;
    _49._m0[7ul] = 0.9469306468963623046875;
    _49._m0[8ul] = 0.02653467655181884765625;
    _40 _51;
    _51._m0[0ul] = 0.02653467655181884765625;
    _51._m0[1ul] = 0.9469306468963623046875;
    _51._m0[2ul] = 0.02653467655181884765625;
    _40 _52;
    _52._m0[0ul] = 0.02653467655181884765625;
    _52._m0[1ul] = 0.02653467655181884765625;
    _52._m0[2ul] = 0.9469306468963623046875;
    _40 _53;
    _53._m0[0ul] = 0.9469306468963623046875;
    _53._m0[1ul] = 0.02653467655181884765625;
    _53._m0[2ul] = 0.02653467655181884765625;
    _40 _54;
    _54._m0[0ul] = 0.16666667163372039794921875;
    _54._m0[1ul] = 0.16666667163372039794921875;
    _54._m0[2ul] = 0.16666667163372039794921875;
    ulong _109 = (ulong(gl_WorkGroupID.x) * 128ul) + ulong(gl_LocalInvocationID.x);
    if (_109 < imp_kernel_kernel_arg_0._m0)
    {
        ulong _115 = _109 * 3ul;
        ulong _116 = _109 * 7ul;
        uint _121 = imp_kernel_kernel_arg_1._m0[_116 + 6ul] * 3u;
        _40 _63;
        for (ulong _125 = 0ul; long(_125) < long(3ul); )
        {
            _63._m0[_125] = imp_kernel_kernel_arg_6._m0[ulong(int(imp_kernel_kernel_arg_4._m0[ulong(int(imp_kernel_kernel_arg_3._m0[ulong(int(imp_kernel_kernel_arg_2._m0[_109]))]))] + imp_kernel_kernel_arg_5._m0[ulong(int(_121)) + _125]))];
            _125 += 1ul;
            continue;
        }
        ulong _149;
        _149 = 0ul;
        uint _168;
        _57 _62;
        ulong _171;
        for (;;)
        {
            if (long(_149) < long(3ul))
            {
                _168 = imp_kernel_kernel_arg_9._m0[ulong(int(imp_kernel_kernel_arg_8._m0[ulong(int(imp_kernel_kernel_arg_7._m0[_115 + _149]))]))] + (imp_kernel_kernel_arg_10._m0[ulong(int(imp_kernel_kernel_arg_1._m0[_116 + _149]))] * 2u);
                _171 = 0ul;
                for (; long(_171) < long(2ul); )
                {
                    _62._m0[(_149 * 2ul) + _171] = imp_kernel_kernel_arg_11._m0[ulong(int(_168)) + _171];
                    _171 += 1ul;
                    continue;
                }
                _149 += 1ul;
                continue;
            }
            else
            {
                break;
            }
        }
        _40 _61;
        for (ulong _185 = 0ul; long(_185) < long(3ul); )
        {
            _61._m0[_185] = _63._m0[ulong(int(imp_kernel_kernel_arg_12._m0[_185]))];
            _185 += 1ul;
            continue;
        }
        ulong _197;
        _197 = 0ul;
        _57 _60;
        ulong _202;
        for (;;)
        {
            if (long(_197) < long(3ul))
            {
                _202 = 0ul;
                for (; long(_202) < long(2ul); )
                {
                    _60._m0[(_197 * 2ul) + _202] = _62._m0[ulong(int(imp_kernel_kernel_arg_13._m0[_197] * 2u)) + _202];
                    _202 += 1ul;
                    continue;
                }
                _197 += 1ul;
                continue;
            }
            else
            {
                break;
            }
        }
        float _218 = _60._m0[0ul] * (-1.0);
        float _221 = _60._m0[1ul] * (-1.0);
        float _238 = abs(((_218 + _60._m0[2ul]) * (_221 + _60._m0[5ul])) + (((_218 + _60._m0[4ul]) * (_221 + _60._m0[3ul])) * (-1.0)));
        _40 _55;
        for (ulong _243 = 0ul; long(_243) < long(3ul); )
        {
            _55._m0[_243] = (_54._m0[_243] * _238) * (((_53._m0[_243] * _61._m0[0ul]) + (_52._m0[_243] * _61._m0[1ul])) + (_51._m0[_243] * _61._m0[2ul]));
            _243 += 1ul;
            continue;
        }
        _40 _50;
        for (ulong _271 = 0ul; long(_271) < long(3ul); )
        {
            _50._m0[_271] = 0.0;
            _271 += 1ul;
            continue;
        }
        ulong _278;
        _278 = 0ul;
        float _281;
        ulong _284;
        float _285;
        for (;;)
        {
            if (long(_278) < long(3ul))
            {
                _284 = 0ul;
                _285 = 0.0;
                for (; long(_284) < long(3ul); )
                {
                    ulong _288 = (_278 * 3ul) + _284;
                    float _294 = _285 + (_49._m0[_288] * _55._m0[_284]);
                    _281 = _294;
                    _284 += 1ul;
                    _285 = _294;
                    continue;
                }
                _50._m0[_278] += _281;
                _278 += 1ul;
                continue;
            }
            else
            {
                break;
            }
        }
        _40 _44;
        for (ulong _305 = 0ul; long(_305) < long(3ul); )
        {
            _44._m0[ulong(int(imp_kernel_kernel_arg_12._m0[_305]))] = _50._m0[_305];
            _305 += 1ul;
            continue;
        }
        _40 _43;
        for (ulong _317 = 0ul; long(_317) < long(3ul); )
        {
            _43._m0[_317] = _44._m0[_317];
            _317 += 1ul;
            continue;
        }
        for (ulong _326 = 0ul; long(_326) < long(3ul); )
        {
            float _345 = atomic_fetch_add_explicit((device atomic_float*)&imp_kernel_kernel_arg_14._m0[ulong(int(imp_kernel_kernel_arg_4._m0[ulong(int(imp_kernel_kernel_arg_3._m0[ulong(int(imp_kernel_kernel_arg_2._m0[_109]))]))] + imp_kernel_kernel_arg_5._m0[ulong(int(_121)) + _326]))], _43._m0[_326], memory_order_relaxed);
            _326 += 1ul;
            continue;
        }
    }
}

