
"""Shared exact arithmetic for the local deletion-set certificates D2, D4, D5."""

from argparse import ArgumentParser
from functools import lru_cache
from math import isqrt
import json
from pathlib import Path
from time import monotonic

from five_point_boundary_diagonal_certificate import CS
from five_point_boundary_wide_certificate import I, S, pt


def bounds(box):
    return pt(box.lo), pt(box.hi)


def sqrt(box):
    assert box.lo >= 0
    return I.raw(isqrt(box.lo * S), isqrt(box.hi * S) + 1)


def kappa_equation(s, u):
    q = 1 / s - 1 - 2 * s
    e = (-q * u).exp()
    return (u - 1 + 4 * s * (1 + 2 * s * u) * e,
            1 + 4 * s * (2 * s - q * (1 + 2 * s * u)) * e,
            4 * (1 + 4 * s * u) * e + 4 * s * (1 + 2 * s * u) * (1 / s**2 + 2) * u * e)


def radial_equation(s, l):
    return (-l * s).exp() - 2 * s * ((l * s**2).exp() + (l * (2 * s**2 - 1)).exp())


def radial_exp_derivative(s, l):
    x = s**2
    return -s * (-l * s).exp() - 2 * s * (x * (l * x).exp() + (2 * x - 1) * (l * (2 * x - 1)).exp())


def validate_root(kind, endpoint, box):
    s = pt(endpoint)
    if kind == "kappa":
        left, right = (kappa_equation(s, x)[0] for x in bounds(box))
        assert I(".99").lo <= box.lo < box.hi <= S
        assert left.hi < 0 < right.lo
    else:
        assert kind == "radial"
        left, right = (radial_equation(s, x) for x in bounds(box))
        assert I("6.2").lo <= box.lo < box.hi <= I("7").hi
        assert right.hi < 0 < left.lo
    return box


@lru_cache(maxsize=20000)
def bracket(kind, endpoint):
    s = pt(endpoint)
    if kind == "kappa":
        f = lambda u: kappa_equation(s, u)[0]
        lo, hi, direction = I(".99").lo, S, 1
    else:
        f = lambda l: radial_equation(s, l)
        lo, hi, direction = I("6.2").lo, I("7").hi, -1
    assert (direction * f(pt(lo))).hi < 0 and (direction * f(pt(hi))).lo > 0
    while hi - lo > S // 10**18:
        mid = (lo + hi) // 2
        value = direction * f(pt(mid))
        if value.hi < 0:
            lo = mid
        elif value.lo > 0:
            hi = mid
        else:
            a, b = mid - S // 10**18, mid + S // 10**18
            assert (direction * f(pt(a))).hi < 0 and (direction * f(pt(b))).lo > 0
            return I.raw(a, b)
    return I.raw(lo, hi)


def energy_derivatives(z, w, l):
    """First z,w derivatives and second zz,zw,ww,zλ,wλ derivatives."""
    m, zero = sqrt(z + w), I(0)
    pairs = [(0, 0), (0, 1), (1, 1), (0, 2), (1, 2)]
    partial = [I(0) for _ in range(3)]
    hessian = [I(0) for _ in pairs]

    def term(c, a, b, da, db, dda, ddb):
        c0, c1, c2 = [CS(0, j, b) for j in range(3)]
        mult = c * a.exp()
        for i in range(3):
            partial[i] += mult * (da[i] * c0 + db[i] * c1)
        for k, (i, j) in enumerate(pairs):
            hessian[k] += mult * ((da[i] * da[j] + dda[k]) * c0
                                  + (da[i] * db[j] + da[j] * db[i] + ddb[k]) * c1
                                  + db[i] * db[j] * c2)

    term(4, -l * m, l * l * w, [-l / (2 * m), -l / (2 * m), -m],
         [zero, l * l, 2 * l * w],
         [l / (4 * m**3), l / (4 * m**3), l / (4 * m**3), -1 / (2 * m), -1 / (2 * m)],
         [zero, zero, zero, zero, 2 * l])
    e = (l * z).exp()
    partial[0] += 4 * l * e
    partial[2] += 4 * z * e
    hessian[0] += 4 * l * l * e
    hessian[3] += 4 * (1 + l * z) * e
    term(2, l * (2 * z + 4 * w - 1), 16 * l * l * (z + w) * w,
         [2 * l, 4 * l, 2 * z + 4 * w - 1],
         [16 * l * l * w, 16 * l * l * (z + 2 * w), 32 * l * (z + w) * w],
         [zero, zero, zero, I(2), I(4)],
         [zero, 16 * l * l, 32 * l * l, 32 * l * w, 32 * l * (z + 2 * w)])
    return partial, hessian


def nesting(a, b, dmax, wmax, step, find=bracket):
    previous = find("kappa", a)
    count, worst = 0, -(10**9) * S
    while a < b:
        end = min(a + step, b)
        current = find("kappa", end)
        s, u = I.raw(a, end), I.raw(current.lo, previous.hi)
        l = u / s
        _, ku, ks = kappa_equation(s, u)
        assert ku.lo > 0
        slope = ks / (ku * s) + u / s**2
        _, (aa, bb, cc, dd, ee) = energy_derivatives(s**2 - I.raw(0, dmax), I.raw(0, wmax), l)
        A, B, C, D, E = pt(aa.lo), pt(bb.hi), pt(cc.lo), pt(dd.hi), pt(ee.lo)
        if min(A.lo, B.lo, C.lo, E.lo) <= 0:
            return False, count, worst / S
        rmax = 2 * B / A
        coef = slope * D - s * A
        upper = -slope * E + 2 * s * B + pt(max(0, coef.hi)) * rmax - s * C / rmax
        worst = max(worst, upper.hi)
        if upper.hi >= 0:
            return False, count, worst / S
        a, previous, count = end, current, count + 1
    return True, count, worst / S


def support(a, b, dmax, wmax, step, find=bracket):
    previous = find("radial", a)
    count, skipped = 0, 0
    margins = [10**6 * S, 10**6 * S, -10**6 * S]
    while a < b:
        end = min(a + step, b)
        current = find("radial", end)
        s, l = I.raw(a, end), I.raw(current.lo, previous.hi)
        z, w = s**2 - I.raw(0, dmax), I.raw(0, wmax)
        _, (aa, bb, cc, az, aw) = energy_derivatives(z, w, l)
        A, B, C = pt(aa.lo), pt(bb.hi), pt(cc.lo)
        if min(A.lo, B.lo, C.lo) <= 0:
            return False, count, skipped
        disc = B * B - A * C
        partial, _ = energy_derivatives(s**2, I(0), l)
        if disc.hi < 0 or (partial[1] + (C - B * B / A) * w / 2).lo > 0:
            a, previous, skipped = end, current, skipped + 1
            continue
        rmax = (B + sqrt(I.raw(0, disc.hi))) / A
        r = I.raw(0, rmax.hi)
        denom = l * radial_exp_derivative(s, l)
        assert denom.hi < 0
        alpha = (az * r - aw) / denom
        m = 8 - 2 / sqrt(z + w)
        d0 = 1 - 4 * s
        J0 = r * (m - az * d0 / denom) - m + aw * d0 / denom
        partial, _ = energy_derivatives(z, w, I(-1))
        gz, gw = partial[:2]
        dm = radial_equation(s, I(-1))
        Jm = r * (-gz - az * dm / denom) + gw + aw * dm / denom
        if alpha.lo <= 0 or J0.lo <= 0 or Jm.hi >= 0:
            return False, count, skipped
        margins = [min(margins[0], alpha.lo), min(margins[1], J0.lo), max(margins[2], Jm.hi)]
        a, previous, count = end, current, count + 1
    return True, count, skipped, [m / S for m in margins]


def original_endpoint(find=bracket):
    box = I(".15095585984919", ".15095585984920")
    for s, direction in zip(bounds(box), (-1, 1)):
        l = find("radial", s.lo)
        diff = (4 * (-l * s).exp() + 4 * (l * s**2).exp() + 2 * (l * (2 * s**2 - 1)).exp()
                - 6 - 3 * (-l / 2).exp() - (-l).exp())
        assert (direction * diff).lo > 0
    u = I.raw(find("kappa", box.hi).lo, find("kappa", box.lo).hi)
    l = u / box
    assert I("6.59852651946710").lo < l.lo <= l.hi < I("6.59852651946757").hi
    _, (aa, bb, cc, _, _) = energy_derivatives(box**2 - I(0, ".0003"), I(0, ".0002"), l)
    c = 2 * l / box * radial_equation(box, l)
    assert min(aa.lo, bb.lo, cc.lo) > 0 and (c - pt(bb.hi) * I(".0002")).lo > 0
    for n in range(10, 81):
        if (4 * ((1 + box**2)**n - I("1.015")**n) - 6).lo > 0 and (n * box).lo > S:
            return n, str(l), (c - pt(bb.hi) * I(".0002")).lo / S
    raise ValueError("Cannot find coefficient tail")


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("mode", choices=("nesting", "support", "endpoint"))
    parser.add_argument("--d-max", default=".0003")
    parser.add_argument("--w-max", default=".0002")
    parser.add_argument("--step", help="Mesh width in the square-pyramid depth s")
    paths = parser.add_mutually_exclusive_group()
    paths.add_argument("--write-roots", type=Path)
    paths.add_argument("--verify-roots", type=Path)
    args = parser.parse_args()
    start = monotonic()
    step = args.step or (".0003" if args.mode == "support" else ".00015")
    widths = [I(x).lo for x in (args.d_max, args.w_max, step)]
    data = {"mode": args.mode, "denominator": S, "widths": widths, "roots": {}}
    if args.verify_roots:
        offered = json.loads(args.verify_roots.read_text(encoding="utf-8"))
        assert all(offered[key] == data[key] for key in ("mode", "denominator", "widths"))
        data = offered

    @lru_cache(maxsize=1000)
    def get_root(kind, endpoint):
        key = f"{kind}:{endpoint}"
        if args.verify_roots:
            return validate_root(kind, endpoint, I.raw(*data["roots"][key]))
        v = bracket(kind, endpoint)
        data["roots"][key] = [v.lo, v.hi]
        return v

    if args.mode == "endpoint":
        result = original_endpoint(get_root)
    elif args.mode == "nesting":
        result = nesting(I(".14367432").lo, I(".15777883").hi, *widths, find=get_root)
        assert result[0], result
    else:
        result = support(I(".15095585984919").lo, I(".15777882923428").hi, *widths, find=get_root)
        assert result[0], result
    if args.write_roots:
        args.write_roots.write_text(json.dumps(data, separators=(",", ":")) + "\n", encoding="utf-8")
    print(args.mode, args.d_max, args.w_max, step, result, round(monotonic() - start, 3), flush=True)


if __name__ == "__main__":
    main()
