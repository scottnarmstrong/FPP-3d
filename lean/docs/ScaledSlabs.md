# Time intervals and independent noise slabs

At record length `L`, a time window `[a,b]` corresponds to the physical
slab between longitudinal coordinates `aL` and `bL`. The construction
`scaledSlab` respects containment. Membership in its interior implies that
the longitudinal coordinate divided by `L` lies strictly inside the window.
The noise information on windows with disjoint interiors is therefore
independent, including at a shared boundary.

The endpoints of any fixed observation eventually form an admissible pair
on the opposite faces of their own slab, since the width-to-length ratio
tends to zero. At each fixed positive duration the logarithmic comparison
scale in the Armstrong–Bou-Rabee slab lemma divided by the record scale
tends to zero. Both statements are uniform in the sense required for the
subsequent coordinatewise argument.
