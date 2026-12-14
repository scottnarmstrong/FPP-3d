# Finite Gaussian transport on one row

This is a finite proof of the entropy estimate behind (rowKL).
It allows arbitrary dependence of the test on the noisy state and
requires a common Lipschitz bound in the terminal innovation.

Fix a single possible record. Its conditional likelihood is a
function \(q\) of the terminal medium with values in \([0,1]\).
All expressions below are weighted by this record mass. Put
\[
  I(q)=\mathbb E q\log q-(\mathbb E q)\log(\mathbb E q).
\]
In particular a zero-mass record needs no convention for a
conditional quotient.

At remaining variance \(p\), write \(w\) for the normalized noisy
medium. Write \(T_p(w,y)\) for the reconstruction of the terminal
medium using the standard Gaussian innovation \(y\). Each coordinate
of the finite family through the cutoff uses the combination
\(\sqrt{1-p}\,w_i+\sqrt p\,y_i\). All other directions are fixed.
Set \(q_p(w,y)=q(T_p(w,y))\) and \(m_p(w)=\mathbb E_y q_p(w,y)\).

## The half step

Split \(y=(x+y')/\sqrt2\) into independent standard normals.
The normalized state at remaining variance \(p/2\) is
\[
 w'=T_{p/(2-p)}(w,x).
\]
The two-step reconstruction identity in `halfBridge_comp`
holds pointwise. Hence the likelihood after seeing \(x\) is
\(m_{p/2}(w')\), with mean \(m_p(w)\). Let \(D_p(w)\) be its
information over \(x\) with \(w\) fixed. The chain rule gives
\[
 \mathbb E_w D_p(w)=I(m_{p/2})-I(m_p).
\]

For a test \(F\) of the final innovation with squared Lipschitz bound
\(L\), write \(\Delta_p(F,w)=\mathbb E_y(q_p-m_p) F\).
Define a finite sequence of costs
\[
 J_0(p,w)=I_y(q_p(w,\cdot)),\qquad
 J_{j+1}(p,w)=D_p(w)+\tfrac34\mathbb E_x J_j(p/2,w').
\]
Here \(I_y\) uses only the fresh normal law at the fixed initial state.
Then for \(t>0\), \(\kappa=\pi/2\), the theorem
`discounted_gap_abs` proves
\[
 |\Delta_p(F,w)|\le J_j(p,w)/t+\kappa^2 Lt\,m_p(w).
\]
For \(j=0\) this follows by Gibbs and Gaussian concentration.
For the induction, the newly projected test has squared Lipschitz
bound \(L/2\). Its Gibbs charge is
\(D_p(w)/t+\kappa^2 Lt\,m_p(w)/4\).
The remaining test of \(y'\) also has squared bound \(L/2\).
Use the induction hypothesis with tilt \(4t/3\), then average over
\(x\). The coefficients of the second term sum to \(1/4+2/3<1\).

## Summing over levels

On \(K\) successive levels \(p_k=p_0 2^{-k}\), \(0\le p_0\le1\),
the mean information increments telescope in \(k\) at each depth.
Consequently
\[
 \sum_{k<K}\mathbb E_w J_j(p_k,w)
  \le \big(4+K(3/4)^j\big) I(q).
\]
Taking \(j=K\) gives `dyadic_likelihood_transport`,
\[
 \sum_{k<K}\mathbb E_w|\Delta_{p_k}(F_k(w,\cdot),w)|
  \le 8 I(q)/t+\kappa^2 Lt K\,\mathbb E q .
\]
This derivation uses exact finite identities. It applies also when
the tests are zero outside the desired set of dyadic levels.
