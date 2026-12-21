namespace nn_grad;

import std;
import math;
import .internal.nn_grad_core;

struct GradTape {
    ok:   bool   = false,
    rc:   i64    = 0,
    loss: f64    = 0.0,
    db:   f64    = 0.0,
    dw:   f64[8] = [0.0; 8],
    dx:   f64[8] = [0.0; 8],
}

inline fn grad_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid or mismatched tensor shape"; }
    return "non-finite input tensor";
}

// Forward + Backward for L = 0.5 * (w.x + b - target)^2
inline fn backward(w: const f64[:], x: const f64[:], b: f64, target: f64) -> GradTape {
    let n = w.len;
    if n < 1 || n > 8 || x.len != n {
        return GradTape { ok: false, rc: 1, .. };
    }
    if !is_finite(b) || !is_finite(target) {
        return GradTape { ok: false, rc: 2, .. };
    }
    let pred = nn_grad_core::dot_wx(w, x, n) + b;
    let err = pred - target;
    var out = GradTape { ok: true, rc: 0, loss: 0.5 * err * err, db: err, .. };
    for i in 0..n {
        out.dw[i] = err * x[i];
        out.dx[i] = err * w[i];
    }
    return out;
}
