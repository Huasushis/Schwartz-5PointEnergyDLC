
"""Two-dimensional Newton initialization for the rational interval certificates."""

from collections import namedtuple
from math import isfinite


Result = namedtuple("Result", "x")


def root(function, x0, tol=1e-11):
    """Return a floating-point candidate. Contraction checks certify the root."""
    x, y = x0
    for _ in range(40):
        f, g = function((x, y))
        u, v = 1e-6 * max(1.0, abs(x)), 1e-6 * max(1.0, abs(y))
        fx, gx = function((x + u, y))
        fy, gy = function((x, y + v))
        a, b = (fx - f) / u, (fy - f) / v
        c, d = (gx - g) / u, (gy - g) / v
        determinant = a * d - b * c
        if not determinant or not isfinite(determinant):
            raise ValueError(f"Singular Newton initializer at {(x, y)}")
        dx = (d * f - b * g) / determinant
        dy = (a * g - c * f) / determinant
        if max(abs(dx), abs(dy)) < tol * max(1.0, abs(x), abs(y)):
            return Result((x - dx, y - dy))
        residual = abs(f) + abs(g)
        step = 1.0
        while step >= 1 / 1024:
            trial = (x - step * dx, y - step * dy)
            try:
                trial_f, trial_g = function(trial)
            except (OverflowError, ValueError, ZeroDivisionError):
                step /= 2
                continue
            if abs(trial_f) + abs(trial_g) < residual:
                x, y = trial
                break
            step /= 2
        else:
            if residual < 1e-10:
                return Result((x, y))
            raise ValueError(f"Newton initializer stalled at {(x, y)}")
    raise ValueError(f"Newton initializer failed at {(x, y)}")
