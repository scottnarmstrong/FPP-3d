# Independence of limiting fields via approximations

The main lemma `observed_limit_independent` takes finitely many restrictions
of a limiting random element. Their real observations are continuous, and
the observation family generates the target sigma-algebra. Suppose that at
each index the observation rows have independent approximations, with each
individual approximation error tending to zero in probability. Then the
limiting restrictions are independent random fields.

For a finite family of observations, flatten the array to a real vector.
The coordinate errors vanish jointly by a finite union bound, so Slutsky
gives the joint limit of the independent rows. The characteristic function
of an independent array factors. Each term is an integral of a bounded
continuous function, so the factorization passes to the limit. To lift this
to fields, compare their joint law with the product of their marginal laws.
They agree on every finite observation array and hence on the entire
observation sigma-algebra by projective uniqueness.
