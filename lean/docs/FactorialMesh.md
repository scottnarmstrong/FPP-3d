# Rational meshes

The uniform subdivision of a rational interval into `j!` steps contains every
earlier factorial subdivision. A rational fraction of the interval first
appears no later than its denominator index. This exhausts every rational time
including both endpoints.

For a composing field and compact path family, `factorial_mesh_action` proves
pointwise eventual equivalence between the action event and existence of a
path in the same family whose successive step costs have sum at most the
threshold. This permits testing closed action events, including atoms at the
threshold, by finite subdivisions.
