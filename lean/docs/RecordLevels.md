# Confined lower tails and the choice of a level

Work in the units of any near record with exponent $0<\rho\le 1/3$. Let $p(H)$ be the probability that the unit cost from zero to zero is at most $-H$ and let $I(H)=-\log p(H)$. The theorem `rate_growth` gives $H/2\le I(H)\le K H^\alpha$ uniformly for large $H$. For the upper bound on $I$, `confined_tail` allows the entire witnessing path to be required to lie in the closed unit ball.

The proof finds a shorter near record at exponent $\rho/2$. By the gauge bounds, one can take its duration at most $v$ and at least a fixed power of $v$ times a positive constant. Its price in the larger units is bounded below by a constant times its duration to the power $2/3$. Concatenating independent negative crossings at this shorter scale, followed by a short remainder with bounded cost, saves order $v^{-1/3}$. Taking $v$ of order $H^{-3}$ costs only a polynomial number of trials. The paths stay inside the unit ball by the change of spatial units. The proof transports the full action by rescaling the path and its budget on all rational times.

Theorem `record_levels` gives a uniform interval of choices above any sufficiently large starting height. For small $\varepsilon$ and $0<\zeta\le1/2$, a level $H$ can be chosen in the interval such that

$$
I((1-2\varepsilon)H)\ge \tfrac34 I(H),\qquad
I((1+\zeta/2)H)\ge (1+c_\zeta)I(H).
$$

Here is a short way to control the preceding window in the proof. Put $A(t)=\log I(\exp(t))$ and $\gamma=\log(4/3)$. First find a window of width $\xi\le\gamma$ on which the total rise is at most $\gamma/2$. Then advance by $\delta=\log(1+\zeta/2)$ until the rise in one step reaches $\delta/2$. Until then the inequality

$$
A(t)-A(y)\le \gamma/2+(t-y)/2,\qquad t-\xi\le y\le t,
$$

persists. For old $y$ this follows by adding the step increment. For newly covered $y$ it follows by monotonicity and $\delta\le\gamma$. The lower growth bound forces a faster step in a uniformly bounded range. This proves the two level inequalities with no rounding of the window width.

The results concern the limiting rational fields. The remaining meeting and cancellation arguments are needed for the original strict upper exponent.
