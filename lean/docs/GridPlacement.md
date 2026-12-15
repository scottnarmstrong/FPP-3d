# Identifying physical and scaled cubes

The physical chain uses cubes based at a grid corner, while the jump
functional uses cubes centered at integer multiples of the width.
`gridPlacement` translates the physical embedding of the first scaled
center to the center of the selected starting cube. The endpoint
translation is the same at both ends.

`gridPair_image` proves that this translation sends the entire scaled
pair with label increment `k' - k` onto the physical pair with labels
`k,k'`. It includes the endpoints of the coordinate intervals. Thus
the same random free-endpoint functional can be used after a single
translation of the white noise.
