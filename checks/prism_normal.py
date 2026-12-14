"""Quadrature check of the two integrations by parts in Prism, Section 10.

One strip coordinate and one younger coordinate. The terminal price uses
a logarithmic sum of two exponentials. A probabilistic record weights
their joint Gaussian law. These identities do not require a geodesic.
Run with NumPy. This tests the identities, not the limiting estimates.
"""
import numpy as np
from numpy.polynomial.hermite_e import hermegauss
from numpy.polynomial.legendre import leggauss


def check(order):
    z, w = hermegauss(order)
    w /= np.sqrt(2*np.pi)
    # Broadcast the coarse strip, coarse younger, strip and younger innovations.
    zs, zy, s, y = [z.reshape([order if j == i else 1 for j in range(4)])
                    for i in range(4)]
    weights = np.einsum("i,j,k,l->ijkl", w, w, w, w)
    p, Q, T = 0.39, 2.8, 1.15
    a, b = np.sqrt(1-p), np.sqrt(p)
    tau = b/a
    xs, xy = a*zs+b*s, a*zy+b*y
    k, m, c = 1.27, -0.83, 0.68
    density = 1+c*np.sin(k*xs+m*xy)
    r = c*np.exp(-p*(k*k+m*m)/2)
    rho = 1+r*np.sin(a*(k*zs+m*zy))
    score = a*k*r*np.cos(a*(k*zs+m*zy))/rho

    def mean(value):
        return np.sum(weights*value)

    # Q log predictions integrate analytically over missing inputs.
    branches = [(0.23, -0.52, -0.17), (1.51, 0.79, 0.21)]

    def terms(strip, young, missing_strip, missing_young):
        for u, v, t in branches:
            yield np.exp(-(u*strip+v*young+t)/Q +
                         p*(missing_strip*u*u+missing_young*v*v)/(2*Q*Q))

    def price(*args):
        return -Q*np.log(sum(terms(*args)))

    hb = price(xs, xy, 0, 0)
    ha = price(a*zs, xy, 1, 0)
    t0, t1 = terms(a*zs, a*zy, 1, 1)
    g = (branches[0][0]*t0+branches[1][0]*t1)/(t0+t1)
    dg = -a*(branches[0][0]-branches[1][0])**2*t0*t1/(Q*(t0+t1)**2)
    v, dv = g*g, 2*g*dg
    A, M = g*s, (hb-ha)/b
    N = M-A
    # F = U psi, J = U (R' - E[R''] x). Only the first three axes enter.
    F, Fx, Fv, J, Jx, Jv = np.zeros((6, order, order, order, 1))
    u, weights_u = leggauss(24)
    for t, wt in zip((u+1)/2, weights_u/2):
        damp = (1-t*t)/(2*T*T)
        sine = np.exp(-damp*v)*np.sin(t*A/T)
        cosine = np.exp(-damp*v)*np.cos(t*A/T)
        at0 = np.exp(-v/(2*T*T))
        F += wt*2*T*sine
        Fx += wt*2*t*cosine
        Fv -= wt*2*T*damp*sine
        J += wt*2*(at0-cosine)
        Jx += wt*2*t/T*sine
        Jv += wt*(2*damp*cosine-at0/T**2)
    psi = lambda val: 2*T*T*(1-np.cos(val/T))
    lhs1 = mean(density*(psi(A)-2*T*T*(1-at0)))
    rhs1 = mean(density*tau*((zs*g-dg)*F-g*(dg*s*Fx+dv*Fv)))
    lhs2 = mean(rho*N*(2*A*at0-2*T*np.sin(A/T)))
    coeff = tau*((zs*g-dg-g*score)*J-g*(dg*s*Jx+dv*Jv))
    rhs2 = mean(rho*N*coeff)
    errors = abs(lhs1-rhs1), abs(lhs2-rhs2), abs(mean(rho*np.exp(-M*b/Q))-1)
    controls = abs(lhs1+rhs1), abs(mean(rho*N*tau*g*score*J))
    return np.array(errors), np.array(controls)


if __name__ == "__main__":
    for n in (16, 24):
        errors, controls = check(n)
        print(f"{n} points per axis. Absolute errors {errors}. "
              f"Reversed sign and omitted score {controls}")
    assert max(errors) < 1e-8
    assert min(controls) > 1e-6
