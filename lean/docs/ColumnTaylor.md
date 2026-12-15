# Reduction to the linear innovation term

For each strip let $M=A+N$ be the normalized price change, where
$A$ is the orthogonal projection onto the strip's linear Gaussian
forms. Put $v=\mathbb E A^2$ under the fresh law. The exact Gaussian
law of $A$ identifies the correction of [the preceding step](SubpowerCorrection.md)
with $\mathbb E R_T(A)$ for
$R_T(x)=x^2-2T^2(1-\cos(x/T))$.

Two applications of the scalar mean value theorem give
$$
|R_T(A+N)-R_T(A)-R_T'(A)N|
\le 4N^2\min(1,A^2/T^2)+2N^4/T^2.
$$

The first term disappears after summation and normalization by the
[mixed tail bound](SubpowerMixedTail.md), in the order $n\to\infty$
then $T\to\infty$. The [fourth moment bound](SubpowerMoments.md)
controls the second term. `subpower_loss_taylor` proves this for
the sum of absolute errors over the full array and every integer
starting age from one to three.

`continuum_subpower_linear` starts from failure of the uniform positive
lower power for continuum FPP. It obtains a subpower sequence along
which the signed sum of $\mathbb E[R_T'(A)N]$ stays bounded below by
a positive multiple of the number of plane-scale pairs, for every
sufficiently large $T$ and then every sufficiently large sequence
index. All averages include the observed state selected by the record.

The remaining lower-bound step is the weighted Gaussian estimate
for this first-order term, equation `linearN` in the manuscript.
