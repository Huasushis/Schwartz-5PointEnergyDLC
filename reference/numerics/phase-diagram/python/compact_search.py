
"""Search and replay rational root charts for the Gaussian feasible-domain boundary."""

from argparse import ArgumentParser
from bisect import bisect_left
from functools import partial
import gzip
import io
import json
from pathlib import Path
from time import monotonic

import five_point_boundary_diagonal_certificate as diagonal
import five_point_boundary_tip_certificate as tip
import five_point_boundary_wide_certificate as wide
from five_point_boundary_wide_certificate import I, S, pt


DEFAULT_RADIUS = {"diagonal": (6, 90), "middle": (4, 16), "upper": (4, 16), "tip": (2, 40)}


INITIAL_RANGES = {
    "diagonal": (("0", ".00001"), (".00001", ".0005"), (".0005", ".0013")),
    "middle": ((".18", ".20"), (".20", ".23"), (".23", ".27"), (".27", ".32")),
    "upper": ((".32", ".33"), (".33", ".35")),
    "tip": (("0", ".001"), (".001", ".04"), (".04", ".10"), (".10", ".115"),
            (".115", ".135"), (".135", ".15")),
}


def minimum(passes, left, right):
    """Find an accepted cutoff and verify the returned test at that cutoff."""
    if not passes(right):
        return None
    candidate = bisect_left(range(left, right + 1), True, key=passes) + left
    assert passes(candidate)
    return candidate


def restricted_parameters(mode, a0, b, beta0):
    if mode in {"diagonal", "middle"}:
        cap = min(I(".143675").hi, b.hi if mode == "diagonal" else (I(".033") / b).hi)
        if cap < a0.lo:
            return None
        return I.raw(a0.lo, cap), lambda a: (a, b, beta0 - 2 * (a - a0))
    if mode == "tip":
        return I(0, 1), lambda t: (a0 + beta0 * t / 2, b, beta0 * (1 - t))
    if (a0 + beta0 / 2).hi >= b.lo:
        return False
    return I(0, 1), lambda t: (a0 + beta0 * t / 2, b, beta0 * (1 - t))


def monotonic_tail(mode, a, b, beta):
    if mode == "tip":
        b, _, u, v, _, aa, _, gap = tip.geom(a, b)
        r = a
        delta = (I(".5") - b)
        qa, qv = aa / u, v / u

        def passes(n):
            if max(qa.hi, qv.hi) >= S:
                return False
            lower = (4 * b * (1 + b) * (1 - I(1) / n)
                     - (4 + 2 * r / gap) * u / (n * r) - delta * beta / gap
                     - 4 * delta * beta * aa / gap * qa ** (n - 2)
                     - 3 * delta * beta * v / (r * gap**2) * qv ** (n - 2))
            return lower.lo > 0

        return passes

    if mode in {"diagonal", "middle"} and beta.lo <= 0 or mode == "upper" and beta.lo < 0:
        return lambda n: False
    z, u, v = 1 + a * b, 1 - a, 1 - b
    aa, bb, gap = 2 * a * a, 2 * b * b, b - a
    if mode == "diagonal":
        largest = lambda x, y: I.raw(max(x.lo, y.lo), max(x.hi, y.hi))
        q, rb = largest(u, v) / z, largest(aa, bb) / z

        def passes(n):
            if max(q.hi, rb.hi) * n > S * (n - 2):
                return False
            lower = (4 * b - 2 * q ** (n - 1) - 2 * a * (n - 1) / z * q ** (n - 2)
                     - 4 * (a + b) * n * rb ** (n - 1)
                     - beta * a * ((n - 1) * (n - 2) // 2) / z**2 * q ** (n - 3))
            return lower.lo > 0

        return passes

    if gap.lo <= 0:
        return lambda n: False
    if mode == "middle":
        q, ra, rb = u / z, aa / z, bb / z

        def passes(n):
            if (n * a).lo <= S or max(q.hi, ra.hi, rb.hi) * (n + 1) > S * n:
                return False
            lower = (4 * b - 2 * q ** (n - 1)
                     - 2 * (a * q ** (n - 1) + bb * rb ** (n - 1)) / gap
                     - beta * (n * a / u * q ** (n - 1) + 4 * n * a * ra ** (n - 1)) / gap)
            return lower.lo > 0

        return passes

    qa, qv = aa / u, v / u
    delta = I(".5") - b

    def passes(n):
        if max(qa.hi, qv.hi) >= S:
            return False
        lower = (4 * b * (1 + b) * (1 - I(1) / n)
                 - (4 * delta + 2 * a / gap) * u / (n * a) - beta / gap
                 - 4 * beta * aa / gap * qa ** (n - 2)
                 - 3 * beta * delta * v / (a * gap**2) * qv ** (n - 2))
        return lower.lo > 0

    return passes


def finite_monotonic(mode, a, b, beta, cutoff):
    if mode == "tip":
        r, delta = a, b
        b, a, u, v, z, aa, bb, gap = tip.geom(r, delta)
        # Two secant sums are reused at successive orders.
        sp, kp = I(0), I(0)
        up, vp, bp = I(1), I(1), I(1)
        for n in range(2, cutoff):
            sp = z * sp + up
            kp = v * kp + bp
            up, vp, bp = up * u, vp * v, bp * bb
            hb = 2 * b * vp + 2 * b * b * (3 - 2 * delta) * kp
            ha = r * up - 2**n * r ** (2 * n) * delta ** (2 * n - 1)
            kn = (ha - hb) / gap
            ka = ((1 - n * a) * u ** (n - 2) - 4 * n * a * aa ** (n - 1) + delta * kn) / gap
            val = 4 * b * r * (1 + b) * sp - 4 * up + 4 * r * aa ** (n - 1) - 2 * kn + beta * ka
            if val.lo <= 0:
                return False
        return True

    u, v = 1 - a, 1 - b
    z, aa, bb, gap = 1 + a * b, 2 * a * a, 2 * b * b, b - a
    if mode == "diagonal":
        for n in range(2, cutoff):
            kn, ka = diagonal.kk(a, b, n)
            val = -2 * u ** (n - 1) + 4 * b * z ** (n - 1) + 4 * a * aa ** (n - 1) - 2 * kn + beta * ka
            if val.lo <= 0:
                return False
    else:
        for n in range(2, cutoff):
            kn = (a * u ** (n - 1) - b * v ** (n - 1) - aa**n + bb**n) / gap
            ka = ((1 - n * a) * u ** (n - 2) - 4 * n * a * aa ** (n - 1) + kn) / gap
            val = -2 * u ** (n - 1) + 4 * b * z ** (n - 1) + 4 * a * aa ** (n - 1) - 2 * kn + beta * ka
            if val.lo <= 0:
                return False
    return True


def tail_after_beta_zero(mode, a0, b, beta0, cutoff=None):
    a = a0 + beta0 / 2
    if mode == "tip":
        delta = b
        geo = tip.geom(a, delta)
        b, _, u, _, z, _, _, _ = geo
        if (2 * b * a * (1 + b) * tip.sec(z, u, 6) - 2 * u**6).lo <= 0:
            return None

        def tail(n):
            return (-4 * n * a + 2 * a * a * tip.sec2(I(1), u, n)
                    + 4 * a * a * b * b * tip.sec2(I(1), z, n)).lo > 0

        moment = lambda n: tip.scaled_mom(a, delta, n, geo)
    else:
        u, z = 1 - a, 1 + a * b
        if (2 * b * z**6 - u**6).lo <= 0:
            return None

        def tail(n):
            return (4 * z**n + 2 * u**n - 6).lo > 0

        moment = lambda n: wide.cpow(a, b, I(0), n)
    n = minimum(tail, 7, 48) if cutoff is None else cutoff
    if n is None or not 7 <= n <= 48 or not tail(n):
        return None
    return n if all(moment(j).lo > 0 for j in range(7, n)) else None


def support(mode, a, b, beta, cutoff=None):
    if mode in {"diagonal", "middle"}:
        coeff = diagonal.coeff if mode == "diagonal" else wide.cpow

        def tail(n):
            return (n * a).lo > S and (4 * (1 + a * b)**n - 6 - 3 * I(".5")**n).lo > 0

        n = minimum(tail, 11, 48) if cutoff is None else cutoff
        if n is None or not 11 <= n <= 48 or not tail(n):
            return None
        for j in range(1, n):
            if j == 10:
                continue
            v = coeff(a, b, beta, j)
            if (6 <= j <= 9 and v.hi >= 0) or (not 6 <= j <= 9 and v.lo <= 0):
                return None
        return n

    if mode == "tip":
        delta = b
        geo = tip.geom(a, delta)
        b, _, u, v, z, _, _, gap = geo

        def tail(n):
            f = (-4 * n * a + 2 * a * a * tip.sec2(I(1), u, n)
                 + 4 * a * a * b * b * tip.sec2(I(1), z, n))
            return (f - 3 * beta * n * n * v ** (n - 1) / gap).lo > 0 and v.hi * (n + 1) < S * n

        def coeff(n):
            return tip.scaled_mom(a, delta, n, geo) + beta * n * tip.scaled_k(a, delta, n, geo)
    else:
        delta, gap = I(".5") - b, b - a
        u, v, z = 1 - a, 1 - b, 1 + a * b

        def tail(n):
            f = 4 * z**n + 2 * u**n - 6
            return (f - 3 * beta * n * n * delta * v ** (n - 1) / gap).lo > 0 and v.hi * (n + 1) < S * n

        def coeff(n):
            return wide.cpow(a, b, beta, n)

    n = minimum(tail, 7, 48) if cutoff is None else cutoff
    if n is None or not 7 <= n <= 48 or not tail(n) or coeff(1).lo <= 0:
        return None
    states = {1: 0}
    for j in range(2, n):
        v = coeff(j)
        signs = ([1] if v.hi > 0 else []) + ([-1] if v.lo < 0 else [])
        if signs:
            states = {s: max(k + (p != s) for p, k in states.items()) for s in signs}
    return n if max(k + (p != 1) for p, k in states.items()) <= 2 else None


def root_seed(mode, midpoint):
    search = {"diagonal": diagonal.guess, "middle": wide.guess, "upper": wide.guess, "tip": tip.guess2}
    return [[v.lo, v.hi] for v in search[mode](midpoint)]


def parameters(mode, box, seed, radius):
    center = [I.raw(lo, hi) for lo, hi in seed]
    if mode == "diagonal":
        a, b, l, beta = diagonal.rootbox(box, center, radius) or (None,) * 4
        return (a, b, l, beta) if a is not None else None
    if mode == "tip":
        result = tip.rootbox2(box, center, radius)
        return (result[0], box, result[1], result[2]) if result else None
    result = wide.root_box(box, center, radius)
    if result is None:
        return None
    a, l, beta = result
    ka, kb = wide.Ka(a, box, l), wide.Kb(a, box, l)
    da, db = (2 * l * x for x in wide.grad(a, box, l))
    if ((kb * da - ka * db).hi >= 0 or a.hi >= I(".143675").lo
            or (a * box).hi >= I(".033").lo or (a + box).hi >= I(".5").lo
            or l.lo <= I("6.94223127945824").hi):
        return None
    return a, box, l, beta


def verify_cell(mode, box, data=None, radius=None):
    seed = root_seed(mode, (box.lo + box.hi) // 2) if data is None else data["center"]
    if radius is None:
        radius = data.get("radius", DEFAULT_RADIUS[mode]) if data is not None else DEFAULT_RADIUS[mode]
    values = parameters(mode, box, seed, radius)
    if values is None:
        return None
    a, b, exponent, beta = values
    support_cutoff = support(mode, a, b, beta, None if data is None else data["support"])
    if support_cutoff is None:
        return None
    sign_cutoff = None
    if mode in {"upper", "tip"}:
        sign_cutoff = tail_after_beta_zero(mode, a, b, beta, None if data is None else data["moments"])
        if sign_cutoff is None:
            return None

    restricted = restricted_parameters(mode, a, b, beta)
    if restricted is False:
        return None
    if restricted is None:
        leaves, attempts = [], 0
        if data is not None:
            assert not data["derivatives"]
    else:
        interval, f = restricted
        if data is None:
            leaves, attempts = subdivisions(
                interval, partial(check_derivatives, mode, f), min_width=S // 10**8, max_attempts=5000,
            )
            if leaves is None:
                return None
        else:
            leaves = data["derivatives"]
            attempts = data["derivative_tests"]
            check_cover(leaves, interval)
            if any(not check_derivatives(mode, f, I.raw(l, h), n) for l, h, n in leaves):
                return None
    return {
        "parameter": [box.lo, box.hi],
        "center": seed,
        "radius": list(radius),
        "root_enclosure": [[x.lo, x.hi] for x in (a, exponent, beta)],
        "support": support_cutoff,
        "moments": sign_cutoff,
        "derivatives": leaves,
        "derivative_tests": attempts,
    }


def check_derivatives(mode, f, box, cutoff=None):
    a, b, beta = f(box)
    passes = monotonic_tail(mode, a, b, beta)
    n = minimum(passes, 4, 65) if cutoff is None else cutoff
    if n is None or not 4 <= n <= 65 or not passes(n):
        return None
    return n if finite_monotonic(mode, a, b, beta, n) else None


def check_cover(cells, interval):
    if not cells or cells[0][0] != interval.lo or cells[-1][1] != interval.hi:
        raise ValueError("Certificate does not span the prescribed interval")
    for index, cell in enumerate(cells):
        if cell[0] > cell[1] or index and cells[index - 1][1] != cell[0]:
            raise ValueError("Certificate cells are not adjacent")


def subdivisions(interval, check, min_width, max_attempts):
    todo, accepted, attempts = [interval], [], 0
    while todo:
        box = todo.pop()
        attempts += 1
        value = check(box)
        if value is not None:
            accepted.append((box.lo, box.hi, value))
            continue
        if box.hi - box.lo < min_width or attempts >= max_attempts:
            return None, attempts
        m = (box.lo + box.hi) // 2
        todo.extend([I.raw(m, box.hi), I.raw(box.lo, m)])
    check_cover(accepted, interval)
    return accepted, attempts


def glue_diagonal(cells, witnesses=None):
    if witnesses is None:
        witnesses = {
            str(x): root_seed("diagonal", x) for cell in cells for x in cell["parameter"]
        }
    def point(x):
        center = [I.raw(lo, hi) for lo, hi in witnesses[str(x)]]
        return diagonal.rootbox(pt(x), center)

    for cell in cells:
        lo, hi = cell["parameter"]
        midpoint = (lo + hi) // 2
        m, l = [I.raw(lo, hi) for lo, hi in cell["center"]]
        d = max(midpoint - lo, hi - midpoint)
        ra, rl = cell["radius"]
        dm, dl = max((ra * d + 1) // 2, 10**10), max((rl * d + 1) // 2, 10**11)
        for endpoint in (lo, hi):
            a, b, exponent, _ = point(endpoint)
            mean = (a + b) / 2
            assert m.lo - dm < mean.lo <= mean.hi < m.hi + dm
            assert l.lo - dl < exponent.lo <= exponent.hi < l.hi + dl
    a, b, l, _ = point(0)
    s = (a + b) / 2
    assert I(".14367432065510").lo < s.lo <= s.hi < I(".14367432065513").hi
    assert I("6.9422312794580").lo < l.lo <= l.hi < I("6.9422312794585").hi
    assert point(I(".0013").hi)[1].lo > I(".18").hi
    return witnesses


def metrics(cells):
    derivatives = [n for c in cells for _, _, n in c["derivatives"]]
    return {
        "chart_cells": len(cells),
        "derivative_leaves": len(derivatives),
        "finite_derivative_sign_tests": sum(n - 2 for n in derivatives),
        "support_orders": [min(c["support"] for c in cells), max(c["support"] for c in cells)],
        "derivative_orders": [min(derivatives), max(derivatives)] if derivatives else [],
    }


def save_bundle(path, obj):
    with path.open("wb") as raw, gzip.GzipFile(fileobj=raw, mode="wb", mtime=0) as gz:
        with io.TextIOWrapper(gz, encoding="utf-8") as stream:
            json.dump(obj, stream, separators=(",", ":"))


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("mode", choices=INITIAL_RANGES)
    parser.add_argument("--sample", nargs=2, metavar=("LEFT", "RIGHT"))
    parser.add_argument("--radius", nargs=2, type=int, help="Twice each half-width multiplier")
    output = parser.add_mutually_exclusive_group(required=True)
    output.add_argument("--write", type=Path)
    output.add_argument("--verify", type=Path)
    args = parser.parse_args()
    ranges = [args.sample] if args.sample else INITIAL_RANGES[args.mode]
    start = monotonic()
    cells, attempts = [], 0
    if args.verify:
        with gzip.open(args.verify, "rt", encoding="utf-8") as stream:
            data = json.load(stream)
        assert data["mode"] == args.mode and data["denominator"] == S
        cells = data["cells"]
        check_cover([c["parameter"] for c in cells], I(ranges[0][0], ranges[-1][1]))
        for cell in cells:
            cell.setdefault("radius", list(DEFAULT_RADIUS[args.mode]))
            assert verify_cell(args.mode, I.raw(*cell["parameter"]), cell) == cell, cell["parameter"]
    else:
        for lo, hi in ranges:
            selected, count = subdivisions(
                I(lo, hi), partial(verify_cell, args.mode, radius=args.radius), min_width=S // 10**9, max_attempts=100000,
            )
            if selected is None:
                parser.error(f"Could not certify {args.mode} over [{lo},{hi}] in {count} attempts")
            cells.extend(c for _, _, c in selected)
            attempts += count
            print(args.mode, lo, hi, metrics(cells), round(monotonic() - start, 2), flush=True)
        check_cover([c["parameter"] for c in cells], I(ranges[0][0], ranges[-1][1]))
    endpoints = None
    if args.mode == "diagonal" and not args.sample:
        endpoints = glue_diagonal(cells, data["endpoints"] if args.verify else None)
    if args.write:
        args.write.parent.mkdir(parents=True, exist_ok=True)
        save_bundle(args.write, {"mode": args.mode, "denominator": S, "cells": cells,
                                "endpoints": endpoints, "outer_attempts": attempts})
    print("PASS", args.mode, metrics(cells), "seconds", round(monotonic() - start, 3), flush=True)


if __name__ == "__main__":
    main()
