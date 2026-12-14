# Curvature of a prediction

Write \(H_r(\nu)\) for the value of the soft minimum at a fixed
record with mean configuration \(\nu\) and remaining Gaussian
amplitudes \(r_i\). The function `priceProfile` integrates over
the independent standard normal coordinates \(Y_i\), evaluating
the cone residual at
\[
  \nu + \sum_i r_i Y_i U_i .
\]
The identity `conePrediction_profile` puts the observed prediction
in this form. The mean is `predictionCenter`.

Let \(v\) be supported on cells whose centers have age at most
\(R\), with \(R\ge W\ge 1\). Put \(E_R=\)`stripEnergy` and
\(C=\)`pathCurvature`. The two bounds are
\[
  |H_r(\nu+v)-H_r(\nu)| \le \sqrt{E_R}\,|v|_2 ,
\]
\[
  H_r(\nu+v)+H_r(\nu-v)
      \le 2H_r(\nu)+2(C+E_R/Q)|v|_2^2.
\]
They are `priceProfile_shift` and `priceProfile_midpoint`.
The first estimate uses the recent length bound of the cone.
For the second, compare both signs to a single path at the central
input and cancel the two linear terms. A countable family of
competitors with the local length bounds suffices before taking the
infimum, including for records sampled from a different environment.

For three residual values \(z,x,y\) at the central and displaced
inputs, the cutoff and floor yield
\[
  \left(\exp(-(C+E_R/Q)|v|_2^2/Q)\,w(z)\right)^2\le w(x)w(y).
\]
Here \(w\) is the cutoff exponential plus the floor. Passing to
means by Cauchy–Schwarz and taking logarithms proves the midpoint
bound. This argument uses neither attainment of an infimum nor a
derivative of a chosen minimizing path.
