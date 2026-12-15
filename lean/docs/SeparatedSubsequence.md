# Identifying distant spatial limits

Theorem `separated_subsequence` combines [joint
tightness](ShiftedSamples.md) with [independent regional
approximations](IndependentTubes.md). For any finite family of
translations whose pairwise distances exceed $2H_n+2$ with
$H_n\to\infty$, the translated rational fields have a subsequential
weak limit consisting of independent copies.

The key order of limits is encoded in `record_diagonal`. First fix
the translations at index $n$, then approximate the joint law by
choosing the record index far enough out. Along this diagonal the
noise tubes are disjoint, and the approximation error vanishes in
probability on each coordinate. The observation maps generate the
Borel field, so independence holds for the full rational fields.
