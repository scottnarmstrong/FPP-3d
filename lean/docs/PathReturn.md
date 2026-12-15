# Returning the adjusted path

Packets 1146–1170 prove the geometric profile matching step of Braids, in the coordinates of the original limiting field. The main statements are `MatchBand.window` for one adjusted field and `EligibleScale.match` for the two possible permutations under a single conditional law.

For a marked band, write $Q$ and $W$ for the local price and width. A cheap adjusted path has to use the changed region. The proof of `TunedPath.active` uses restoration to exclude a path which stays outside it. Restoration on the two short end pieces then costs at most $\varepsilon Q$ on each. At the entrance of a wrong tube, one could use the old continuation to obtain two near minimizers in the same family with separated positions. The first stability test forbids this. The return theorem gives an old near minimizer in the prescribed outgoing family which agrees with the adjusted path from the outgoing face onward. The allowed error is measured relative to the old free price less the prescribed saving, so the same argument applies to optimizers forced through points of the cut window.

Two old visits in one family meet before the cut. For a common point of the closed graphs, the meeting need not be at a rational time. The proof of `crossing_transfer` approximates it on the two trajectories by separate rational times and uses the arrival estimates in each field. Applying the resulting comparison in both orders proves equality of arrival increments for every point of the closed window. The second stability test confines all adjusted near minimizers to the half-sized window.

The window radius is chosen after the first stability tolerance and before the second. The price and endpoint tolerances are chosen after both. The smaller cut duration can still be selected later. The bound in `MatchingLaw` applies to every event containing the successful output, avoiding a measurability assumption on an uncountable test of arrival profiles.

The next step is to construct measurable exterior tests for the successful profiles and confinement and to use their conditional probabilities for cancellation.
