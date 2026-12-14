# Gaussian exposure at discrete times

The stochastic drift estimates in *Prism* can be obtained from finite Gaussian experiments. Write $q$ for an atom likelihood and $T_p(w,y)$ for the terminal state given the current state $w$ with variance $p$ still hidden. The coordinates $y$ are independent standard Gaussians. At this state put

$$
m_p=E_y q(T_p), \qquad m_p V_{p,i}=p^{-1/2} E_y[y_iq(T_p)].
$$

Both quantities are measurable. The definition of $V$ sets it equal to zero at zero mass, where the displayed numerator also vanishes. For a bounded observable $F$ let $m_p W_p=E_y[q(T_p)F(T_p)]$.

For $0<s\le p\le1$ with $s<1$, expose a new Gaussian vector $x$ and denote the new state by $w'$. The two-stage noise identity and a two-dimensional orthogonal change of variables give

$$
E_x m_s(w')V_s(w')=m_p V_p, \quad
E_x[x_i m_s(w')]=\sqrt{p-s}\,m_p V_{p,i}, \quad
E_x m_s(w')W_s(w')=m_p W_p.
$$

These identities are proved in `BridgeScore`, `BridgeMark` and `BridgeMoment`. The unnormalized laws keep rare records in the same experiments as frequent ones.

Apply the entropy inequality to the linear Gaussian test $\sqrt{p/2}\, V_p\cdot x$ at $s=p/2$. The revealed moment identity computes the linear term exactly. The Gaussian log moment generating function costs half that amount. This gives

$$
p E_w m_p |V_p|^2 \le 4\bigl(I_{p/2}(q)-I_p(q)\bigr),
$$

where $I_p(q)$ is the entropy of $m_p$ relative to its mass. Summing along $p=\alpha 2^{-k}$ telescopes for any $0<\alpha\le1$. The modules `DriftEnergy` and `SampledDrift` prove the estimate even when only a different subset of coordinates is charged at each time. The theorem `trip_drift_energy` sums over actual crossing records and planes, using their information budget.

The weighted square estimate in `BridgeSquare` gives monotonicity of the second moment of any weighted martingale under these finite observations. In particular $E m_p W_p^2 \le E q F^2$. The modules `WeightedSquare` and `BridgeMoment` also give the integrability, polarization and martingale identities for linear combinations of $V_{p,i}$ and $W_p$.

These proofs do not yet bound the two error terms in `continuum_subpower_obstruction`.
