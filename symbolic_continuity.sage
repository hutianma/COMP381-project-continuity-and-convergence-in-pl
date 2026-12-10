x = var('x')

cases = [
    ("x^2 + 1 at 0", 0, x**2 + 1, x**2 + 1, 1),
    ("step at 0", 0, 0*x, 0*x + 1, 1),
    ("step at sqrt(2)", sqrt(2), 0*x, 0*x + 1, 1),
    ("10^9*x at 0", 0, 10**9*x, 10**9*x, 0),
    ("sin(x)/x, value 0 at 0", 0, sin(x)/x, sin(x)/x, 0),
    ("sin(x)/x, value 1 at 0", 0, sin(x)/x, sin(x)/x, 1),
]

for name, c, left_expr, right_expr, value in cases:
    try:
        left = limit(left_expr, x=c, dir='minus')
        right = limit(right_expr, x=c, dir='plus')

        print(name)
        print(f"  left limit  = {left}")
        print(f"  right limit = {right}")
        print(f"  f(c)        = {value}")
        print()
    except Exception as e:
        print(f"{name}: {type(e).__name__}: {e}")