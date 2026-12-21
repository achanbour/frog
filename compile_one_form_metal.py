from firedrake import *
import pyop3 as op3

GEM = {
    "pyop3_compiler_parameters": {"backend": "gem"},
    "form_compiler_parameters": {"backend": "gem"},
}

mesh = UnitSquareMesh(1, 1)
V = FunctionSpace(mesh, "DG", 1)
f = Function(V)
v = TestFunction(V)
form = f * v * dx

gpu = op3.MetalGPU()
with op3.offloading(gpu):
    assemble(form, **GEM)