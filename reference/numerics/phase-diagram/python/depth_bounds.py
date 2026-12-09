
"""Exact Bernstein and coefficient-derivative certificates for the depth bounds."""

from argparse import ArgumentParser
from fractions import Fraction as Q
from math import comb
from pathlib import Path
import json

from compact_search import check_cover, minimum
from five_point_boundary_diagonal_certificate import kk
from five_point_boundary_wide_certificate import I, S


class Polynomial:
    """Sparse Laurent polynomials over the rationals during expression building."""

    def __init__(self, terms):
        self.terms = {degree: Q(coef) for degree, coef in terms.items() if coef}

    @classmethod
    def wrap(cls, value):
        return value if isinstance(value, cls) else cls({0: value})

    def __add__(self, other):
        result = self.terms.copy()
        for power, coef in self.wrap(other).terms.items():
            result[power] = result.get(power, 0) + coef
        return Polynomial(result)

    __radd__ = __add__

    def __neg__(self):
        return Polynomial({power: -coef for power, coef in self.terms.items()})

    def __sub__(self, other):
        return self + -self.wrap(other)

    def __rsub__(self, other):
        return self.wrap(other) + -self

    def __mul__(self, other):
        result = {}
        for p, x in self.terms.items():
            for q, y in self.wrap(other).terms.items():
                result[p + q] = result.get(p + q, 0) + x * y
        return Polynomial(result)

    __rmul__ = __mul__

    def __pow__(self, exponent):
        assert exponent >= 0
        value = self.wrap(1)
        for _ in range(exponent):
            value *= self
        return value


def moment(a, b, n):
    return 2 * (1 - a)**n + 2 * (1 - b)**n + 4 * (1 + a * b)**n + (2 * a * a)**n + (2 * b * b)**n


def ref(n):
    return 6 + 3 * Q(1, 2)**n


def margin(poly, left, right):
    powers = poly.terms
    degree = max(powers)
    assert min(powers) >= 0
    span = right - left
    shifted = [
        span**j * sum(coefficient * comb(k, j) * left ** (k - j)
                      for k, coefficient in powers.items() if k >= j)
        for j in range(degree + 1)
    ]
    lower = min(sum(shifted[j] * Q(comb(k, j), comb(degree, j)) for j in range(k + 1))
                for k in range(degree + 1))
    return degree, lower


def bernstein():
    a = Polynomial({1: 1})
    b = Q(".3739") - a
    z = 1 + a * b
    line = [
        2 * b * z**5 - (1 - a)**5, 2 * a * z**5 - (1 - b)**5,
        moment(a, b, 6) - ref(6) - Q(".020"),
        moment(a, b, 7) - ref(7) + Q(".003"),
        moment(a, b, 8) - ref(8) - Q(".006"),
        moment(a, b, 9) - moment(a, b, 8),
    ]
    b = Polynomial({-1: Q(".033")})
    z = 1 + Q(".033")
    hyperbola = [
        a**5 * (2 * a * z**5 - (1 - b)**5),
        a**12 * (moment(a, b, 6) - ref(6) - Q(".017")),
        a**14 * (moment(a, b, 7) - ref(7) + Q(".012")),
        a**16 * (moment(a, b, 8) - ref(8) + Q(".009")),
        a**18 * (moment(a, b, 9) - ref(9) - Q(".026")),
        a**20 * (moment(a, b, 10) - moment(a, b, 9)),
    ]
    for label, polynomials, lo, hi in [
        ("line", line, ".1509", ".18695"),
        ("product", hyperbola, ".066", ".151"),
    ]:
        for index, poly in enumerate(polynomials, 1):
            d, lower = margin(poly, Q(lo), Q(hi))
            assert lower > 0
            print(label, index, "degree", d, "boxes", 1, "margin", float(lower))


def analytic_tail(n):
    q, r, z = I(".84"), I(".104"), I("1.0206")
    assert (I(".857") / z).hi <= q.hi and (I(".1058") / z).hi <= r.hi
    if max(q.hi, r.hi) * n > S * (n - 2):
        return False
    lower = (4 * I(".14367") - 2 * q ** (n - 1) - 2 * I(".23") * (n - 1) / z * q ** (n - 2)
             - 4 * I(".46") * n * r ** (n - 1)
             - I(".198") * I(".23") * ((n - 1) * (n - 2) // 2) / z**2 * q ** (n - 3))
    return lower.lo > 0


def has_derivatives(a, b, nmax):
    if a.lo > b.hi:
        return True
    s0 = I(".14367432065510", ".14367432065513")
    beta = I(".197271094034", ".197271094039") - 2 * (a + b - 2 * s0)
    if beta.lo <= 0 or beta.hi > I(".198").hi:
        return False
    z = 1 + a * b
    for n in range(2, nmax):
        k, ka = kk(a, b, n)
        _, kb = kk(b, a, n)
        da = -2 * (1 - a)**(n - 1) + 4 * b * z**(n - 1) + 4 * a * (2 * a * a)**(n - 1) - 2 * k + beta * ka
        db = -2 * (1 - b)**(n - 1) + 4 * a * z**(n - 1) + 4 * b * (2 * b * b)**(n - 1) - 2 * k + beta * kb
        if min(da.lo, db.lo) <= 0:
            return False
    return True


def cover(a, b, nmax):
    if has_derivatives(a, b, nmax):
        return None
    dims = [a, b]
    index = max(range(2), key=lambda i: dims[i].hi - dims[i].lo)
    chosen = dims[index]
    assert chosen.hi - chosen.lo > S // 10**11
    mid = (chosen.lo + chosen.hi) // 2
    dims[index] = I.raw(chosen.lo, mid)
    left = cover(*dims, nmax)
    dims[index] = I.raw(mid, chosen.hi)
    right = cover(*dims, nmax)
    return [index, mid, left, right]


def replay(a, b, nmax, tree):
    if tree is None:
        assert has_derivatives(a, b, nmax)
        return 1
    dims = [a, b]
    index, mid, left, right = tree
    assert index in (0, 1)
    chosen = dims[index]
    assert chosen.lo < mid < chosen.hi
    dims[index] = I.raw(chosen.lo, mid)
    count = replay(*dims, nmax, left)
    dims[index] = I.raw(mid, chosen.hi)
    return count + replay(*dims, nmax, right)


def main():
    parser = ArgumentParser(description=__doc__)
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--write", type=Path)
    group.add_argument("--verify", type=Path)
    args = parser.parse_args()
    bernstein()
    a, b = I(".14367432065510", ".151"), I(".14367432065510", ".23")
    if args.write:
        n = minimum(analytic_tail, 4, 32)
        assert n is not None
        data = {"denominator": S, "order": n, "tree": cover(a, b, n)}
        args.write.parent.mkdir(parents=True, exist_ok=True)
        args.write.write_text(json.dumps(data, separators=(",", ":")) + "\n", encoding="utf-8")
    else:
        data = json.loads(args.verify.read_text(encoding="utf-8"))
        assert data["denominator"] == S
    n = data["order"]
    assert 4 <= n <= 32 and analytic_tail(n)
    count = replay(a, b, n, data["tree"])
    print("PASS 12 Bernstein inequalities on two full intervals")
    print("PASS coefficient derivatives from order 2 to", n - 1, "with", count, "leaves")


if __name__ == "__main__":
    main()
