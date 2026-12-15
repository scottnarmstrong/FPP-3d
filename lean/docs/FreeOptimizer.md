# The minimizing trajectory with a smooth starting price

Packets 496–520 formalize the uniqueness, diameter and coarse motion assertions in Section 6 of Braids for the rational time field. A path is compared with all finite-action competitors, with no restriction on the terminal point.

For a center $p$ and a steepness $\ell\ge 1$ the initial penalty is $\ell(\sqrt{1+\|x-p\|^2}-1)$. Two perturbations suffice to control path spread. Translation tests the gradient of this penalty. The inverse estimate for the gradient follows from the identity relating the height to the slope. A shear stopped at a prescribed time tests the increment from the initial position. The probability bounds come from the earlier finite perturbation argument.

* `free_optimizer_measurable` gives a Borel trajectory attaining the minimum almost surely. The proof tests membership of the optimizer in each closed set by a countable exhaustion of compact action witnesses. Uniqueness turns the resulting events into a null-measurable version of the trajectory, extended by zero off the unit interval.
* `FreeNear.control` bounds all positions, the initial penalty and the square-root modulus for slack at most one by a polynomial in a common random bound and the size of the center. `InterpolatedLimit.unitBudget_exp` gives the common bound an exponential moment. The estimates are uniform in steepness.
* `free_diameter` bounds by $h^{1/20}$ the probability of diameter greater than $\delta h^{1/100}$ among paths with slack at most $C h^{3/20}$. The threshold for $h$ is uniform over bounded centers and $1\le \ell\le (1+\log(1/h))^\alpha$, for fixed $\delta,C>0$ and $\alpha\ge0$. This proof uses a deterministic mesh and a union bound.

The sharper motion estimates at the record width and the signed derivative argument require separate work. The strict upper bound remains open in the formalization.
