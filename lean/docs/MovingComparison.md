# Moving both endpoints of a directed cost

`moving_comparison` compares costs for any field satisfying exact
composition. There are three long intervals, with endpoints changed one
at a time. Assume each has minimizing crossings in the ball of radius
$H$ for all endpoint data in the ball of radius $B\le H$.

Cut before both final times and after both initial times. Suppose the
four resulting short connections have duration at least $r$ and their
kinetic corrections on the radius-$H$ window are bounded by $\delta$.
Changing each time and each spatial point by at most $\eta$ then changes
the directed cost by at most

$$ 2\left[\left(\frac{2H}{r}+\frac{2H^2}{r^2}\right)\eta+2\delta\right]. $$

The comparison tests a minimizing crossing for one endpoint against
the other endpoint and reverses the roles. `moving_cuts` chooses the
two common planes so that all four short durations lie in $[r,2r]$.
