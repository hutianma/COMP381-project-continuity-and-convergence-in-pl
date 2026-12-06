import math
from hypothesis import given, settings, strategies as st

EPS, DELTA = 1e-2, 1e-6

def check_continuity(name, f):
    @settings(max_examples=1000, database=None)
    @given(a=st.floats(-10, 10), h=st.floats(-DELTA, DELTA))
    def test(a, h):
        assert abs(f(a + h) - f(a)) < EPS

    try:
        test()
        print(f"{name:12s}: PASSED (no counterexample in 1000 samples)")
    except AssertionError as e:
        print(f"{name:12s}: FAILED {getattr(e, '__notes__', '')}")

c = math.sqrt(2)

cases = {
    "x^2 + 1":     lambda x: x**2 + 1,
    "step at 0":   lambda x: 0.0 if x < 0 else 1.0,
    "step at c":   lambda x: 0.0 if x < c else 1.0,
    "1e9 * x":     lambda x: 1e9 * x,
}

for name, f in cases.items():
    check_continuity(name, f)