n = var('n')

series = {
    "1/n (harmonic)":1/n,
    "1/2^n":1/2**n,
    "(-1)^(n+1)/n (alternating)":(-1)**(n+1)/n,
    "rearranged (one +, two -)": (1/(2*n - 1) - 1/(4*n - 2) - 1/(4*n)),
    "1/(n^3 sin(n)^2) (Flint Hills)":1/(n**3 * sin(n)**2),
}

for name, term in series.items():
    try:
        print(f"{name:35}:", sum(term, n, 1, oo))
    except Exception as e:
        print(f"{name:35}: raised {type(e).__name__} - {e}")