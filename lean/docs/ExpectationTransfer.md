# Passing signed expectations to the weak limit

Suppose continuous observables $F,G$ on the field space satisfy
$F^2\le G$. Assume the finite-record expectations of $G$ are eventually
bounded by one finite number $K$. `rational_upper_expectation` and
`rational_lower_expectation` show that each eventual upper or lower
bound on the signed expectation of $F$ persists at the limit.

For any $\epsilon>0$, the function
$1/\epsilon+\epsilon G+F$ is nonnegative.
Apply the lower integral form of Portmanteau to this function.
After cancellation of the additive term, the possible loss is at most
$\epsilon K$. Letting $\epsilon$ decrease gives the upper estimate.
Applying it to $-F$ gives the lower estimate. In particular
`rational_exact_expectation` preserves an eventual exact identity.
