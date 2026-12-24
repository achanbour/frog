from firedrake import *
from firedrake.assemble import get_assembler
import pyop3 as op3
import numpy as np

pyop3_cp = {"backend": "gem"}
form_cp = {"backend": "gem"}

GEM = {
    "pyop3_compiler_parameters": pyop3_cp,
    "form_compiler_parameters": form_cp,
}

mesh = UnitSquareMesh(1, 1)
x,y = SpatialCoordinate(mesh)
V = FunctionSpace(mesh, "DG", 1)
f = Function(V)
f.interpolate(x+y)
v = TestFunction(V)
form = f * v * dx

# assemble(form, **GEM)

assembler = get_assembler(form, **GEM)
tensor = assembler.allocate()
loop, _ = assembler.parloops(tensor)[0]  # parloop_info
ctx = loop._get_execution_context({"optimize": True, **pyop3_cp})
# CompiledCodeExecutor: stores compiled kernel + buffers of call
executor = ctx.compile()
breakpoint()

# Execute the compiled kernel and read results back
# executor(new_buffers=None)
# print(tensor.dat.data_ro)
# [0.27335533 0.19665567 0.19665567 0.059978   0.13667767 0.13667767]

# Fetch buffers of the current call
for i, buf_view in enumerate(executor.kernel_name_to_buffer_info.values()):
    # the buffer index used in the filename allows us to bind buffers
    # with kernel ags during kernel launch
    np.save(f"./device_buffs/arg{i}.bin", buf_view.handle)
