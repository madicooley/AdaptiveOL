# Full-field Burgers benchmark

Section 7.6 uses unforced periodic viscous Burgers on `[-1, 1]` with viscosity
`0.001`. The initial condition combines the three background harmonics in
Eq. (53) and three nested oscillatory packets with the periodic envelope in
Eq. (54). The widths decrease by level, and the frequency bands are 1–3, 4–8,
and 10–20. The packet formula has period one, so it repeats twice over the
length-two computational domain.

With Chebfun on the MATLAB path, run the following from this directory.

```matlab
gen_burgers_hier_3L(2, 'burgers_full_field_smoke.mat');
```

Calling `gen_burgers_hier_3L()` writes 1,200 samples to
`burgers_full_field_neg1_to_1.mat`. Each sample has 256 periodic spatial
points and 101 time points including both `t = 0` and `t = 1`. The generator
writes MATLAB v7.3 arrays `ic` (sample by space), `output` (sample by time by
space), and `k_levels` (sample by packet level). Both fields use the stored
grid `x`. The seeded generator updates `accepted_count` after each completed
sample and reports errors to the caller.

## Archived files

- `burgers_chebfun_periodic_hierarchical3l_packets_neg1_to_1_fullsolns.mat`
  is the archive used by `vis_burgers_v2_data.ipynb` for the manuscript
  benchmark. It contains 1,200 trajectories with the dimensions above.
  Its input grid `x` includes both endpoints, and its trajectory uses
  Chebfun's periodic grid with the right endpoint omitted. The notebook uses
  the respective coordinates in its trajectory plots and retains the
  archived coordinate convention in its training-data preparation example.

