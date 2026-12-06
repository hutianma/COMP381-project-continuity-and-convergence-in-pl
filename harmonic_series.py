import math
import numpy as np

s = np.float32(0.0)
n = 1
while True:
    term = np.float32(1.0) / np.float32(n)
    new_s = s + term
    if new_s - s <= 0: #stopping criterion
        print("n =", n)
        print("sum =", s)
        print("term =", term)
        print("spacing =", np.spacing(s))
        print(type(s))
        break
    s = new_s
    n += 1

print(math.log2(2097152))

'''
import math
import numpy as np

N = 2**21
terms = np.float32(1.0) / np.arange(1, N + 1, dtype=np.float32) 

# (a) forward
s_forward = np.float32(0.0)
for t in terms:
    s_forward += t

# (b) backward
s_backward = np.float32(0.0)
for t in terms[::-1]:
    s_backward += t

# (c) NumPy build-in summation
s_numpy = np.sum(terms)

# (d) reference：float64 + precise summation
s_ref = math.fsum(1.0 / k for k in range(1, N + 1))

print(f"N = {N}")
print(f"Reference: {s_ref:.15f}\n")

for name, result in [
    ("Forward", s_forward),
    ("Backward", s_backward),
    ("NumPy", s_numpy),
]:
    error = abs(float(result) - s_ref)
    print(f"{name:8s}: {float(result):.15f} | absolute error = {error:.8e}")
'''