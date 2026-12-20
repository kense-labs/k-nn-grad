import std;
import math;
import nn_grad from "..";

fn main() {
    let w = [2.0, -1.0];
    let x = [3.0, 4.0];
    // pred = 6 - 4 + 1 = 3, target = 1 -> err = 2, loss = 2, dw = [6, 8], dx = [4, -2]
    let r = nn_grad::backward(w[..], x[..], 1.0, 1.0);
    assert(r.ok && abs(r.loss - 2.0) < 1.0e-12 && abs(r.db - 2.0) < 1.0e-12 && abs(r.dw[0] - 6.0) < 1.0e-12 && abs(r.dx[1] + 2.0) < 1.0e-12);

    let x_bad = [1.0];
    let bad = nn_grad::backward(w[..], x_bad[..], 0.0, 0.0);
    assert(!bad.ok && bad.rc == 1);
    assert(nn_grad::grad_diagnostic(bad.rc) == "invalid or mismatched tensor shape");

    let b2 = nn_grad::backward(w[..], x[..], exp(1000.0), 1.0);
    assert(!b2.ok && b2.rc == 2);
    assert(nn_grad::grad_diagnostic(0) == "ok");
    assert(nn_grad::grad_diagnostic(2) == "non-finite input tensor");
    print("E2E OK");
}
