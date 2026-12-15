# A single weak limit for the full rational-time field

`rational_limit` proves that a critical sequence of the actual
three-dimensional white-noise model admits a strictly increasing
subsequence whose joint law converges weakly on

$$ \prod_{t,u\in\mathbb Q,\ t<u}
   C(\mathbb R^2\times\mathbb R^2,\mathbb R). $$

Each factor has the compact-open topology. Thus the convergence is
joint over all rational time pairs, with locally uniform convergence
in space in the topology used for the laws. The limiting probability
measure supplies the canonical probability space for the next steps.

`countable_joint_tight` first chooses compact sets for the individual
coordinates with summable errors and applies Tychonoff's theorem.
`tight_law_subsequence` applies Mathlib's forward Prokhorov theorem,
using metrizability to extract a sequence.

This construction is conditional on the critical records supplied
under failure of a strict subcritical upper estimate. It does not
identify a unique limit or assert convergence of the unrestricted
FPP scaling family.
