namespace nn_grad_core;

import std;
import math;

inline fn dot_wx(w: const f64[:], x: const f64[:], n: i64) -> f64 {
    var s = 0.0;
    for i in 0..n { s += w[i] * x[i]; }
    return s;
}
