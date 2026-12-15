# Earlier Lean verification runs

On 2026-12-15 a clean compile of the
production library at [6ba4961](https://github.com/scottnarmstrong/FPP-3d/tree/6ba4961bcb5538511e622fd877892427995a49c7/lean)
passed [full kernel replay](replay-6ba4961.txt) of all 807 local
modules, including the positive lower power and the earlier subdiffusive upper power. The log combines successful
batches of at most 16 modules. After interruptions by signal 15, unfinished
modules and batches were restarted in the same clean archive. All 892 source
and project files matched the pinned revision after replay. The 3,187
public declarations checked used at most `propext`, `Classical.choice`
and `Quot.sound`. Earlier replays covered [533 modules](replay-67eaa1d.txt),
[222 modules](replay-78eae73.txt) and [118 modules](replay-98f0740.txt).
At [d14413b](https://github.com/scottnarmstrong/FPP-3d/tree/d14413bc2835f86bfab7ceea5f79643483edcfe8/lean)
the [joint check](replay-d14413b.txt) imported 1,227 modules and
checked the axioms of 4,405 public declarations together. For the 807 modules
above, both the sources and the fingerprints of the compiled files matched
the earlier replay. All 420 additional modules compiled and passed kernel
replay, including the renamed declarations in the upper-bound branch.
The static check now rejects duplicate names across branches.

The next [joint check](replay-de23b6e.txt) at
[de23b6e](https://github.com/scottnarmstrong/FPP-3d/tree/de23b6ea648a7670c5d915bab355baf90fed5144/lean)
covers the reduction to signed covariances. The 1,227 previous sources
and compiled fingerprints matched. All 365 additional modules compiled
and passed kernel replay. A single import of all 1,592 modules checked
the axiom dependencies of 6,326 declarations.

The [joint check](replay-a2cf16c.txt) at
[a2cf16c](https://github.com/scottnarmstrong/FPP-3d/tree/a2cf16cd0046bd0ff74b25abfe7d3b49a0251f8a/lean)
covers conditional forcing of a confined crossing. It matched the 1,592
previous sources and compiled fingerprints, then compiled and replayed
379 additional modules. A single import of all 1,971 modules checked
the axiom dependencies of 7,757 declarations, including `FPP3.ready_rows`.
