# Hierarchical Kuramoto–Sivashinsky benchmark

Section 7.7 maps a periodic initial condition to its full solution field.
The generator implements Eq. (56) with a Fourier ETDRK4 solver and uses
the three background harmonics and nested packets in Eqs. (57)–(60).
The packet frequency bands are 1–3, 4–8, and 10–20. The full archive uses
`L = 32*pi`, `T = 60`, 256 spatial points on `[0, L)`, and 101 saved time
points including both endpoints. Generation uses an internal step of `0.05`.

Run from this directory in MATLAB.

```matlab
gen_ks_hier(2, 'ks_hier_smoke.mat');
```

Calling `gen_ks_hier()` writes 1,200 samples to
`ks_periodic_hierarchical3l_packets_generated.mat`. The seed is zero with the
Twister generator. MATLAB v7.3 arrays `ic` and `output` have dimensions
sample-by-space and sample-by-time-by-space, respectively. Each initial
condition equals its trajectory at the first saved time. The generator
records packet frequencies, centers, widths, and amplitudes and updates
`accepted_count` after each completed sample.

The solver preserves the archived Fourier convention, which sets the
Nyquist entry to zero for both the nonlinear derivative and the linear
symbol. The exact even-derivative symbol would damp that mode.

## Dataset files

- `ks_periodic_hierarchical3l_packets_fullsolns.mat` is the full benchmark
  archive used by `vis_ks_data.ipynb`. It is excluded from Git by the root
  `.gitignore`. To visualize regenerated data, set `dataset_path` in the
  notebook to the generated file.

