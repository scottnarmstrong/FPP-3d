# Equicontinuity in probability for moving time pairs

`record_uniform_modulus` fixes a bounded range of positive durations,
a bounded spatial window, an accuracy $\epsilon>0$ and an error
probability $\delta>0$. It gives $\eta>0$ such that for every record
index and every two deterministic time pairs within $\eta$ in both
times, the following holds outside a set of outer measure at most
$\delta$. All endpoint choices in the window differing by at most
$\eta$ at each end have directed costs differing by at most $\epsilon$.

The proof allocates probability $\delta/7$ to each of three crossing
bounds and four short-step corrections. Choose the crossing radius
first, then a short duration $k^{-3}$, then the allowed endpoint
displacement. The deterministic Lipschitz bound at each of the finitely
many early records permits a further decrease of the displacement to
cover all indices.

`record_spatial_modulus` specializes to one time pair and the product
metric on the two endpoint positions. The estimate is simultaneous over
the spatial window. Its exceptional set may depend on the deterministic
time pair.
