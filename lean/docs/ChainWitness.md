# A witness for the slab-chain reward

The weight of a pair of physical grid cubes is the supremum of the
exponential reward over a fixed countable dense subset of their product.
This makes the weight measurable as a function of endpoint evaluations.
For a continuous version of the slab costs the same weight bounds the
reward for every pair of endpoints, by a closed-set argument.

The proof of `chain_witness` uses the attained lexicographic minimizing
chain of Armstrong and Bou-Rabee. Its grid indices belong to a finite set
of candidate paths with controlled transverse increments. The chain
reward factors over successive steps. Each factor is bounded by the
weight of the corresponding pair of cubes, including when a minimizing
position lies on a cube boundary.
