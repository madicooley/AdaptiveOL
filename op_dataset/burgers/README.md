# Standard periodic Burgers dataset

This generator accompanies §7.5 of the paper. It evolves periodic Gaussian
random initial conditions on `[0, 1]` to `t = 1` with viscosity `0.001`.
The Gaussian random field uses `gamma = 2.5`, `tau = 5`, and `sigma = 25`.

With [Chebfun](https://www.chebfun.org/) on the MATLAB path, run from this
directory:

```matlab
rng(42, 'twister');  % Optional seed for repeatable draws
gen_burgers_GRF_ICs(4, 'burgers_smoke.mat');
```

Calling `gen_burgers_GRF_ICs()` generates 1,200 samples in
`burgers_chebfun_grf_0_to_1.mat` in the current directory. The MAT file stores
`ic` and `output` as sample-by-space matrices with 8,192 columns. It also
stores the spatial coordinates `x`, the 500 time points in `tspan` (499 time steps), and
the PDE and random-field parameters. Pass `true` as the third argument to
save all snapshots with dimensions sample-by-time-by-space. Use a small
sample count for trajectory files because they grow by about 31 MiB per sample
before compression.

The training script and the final-time plots in `vis_burgers_data.ipynb` read
the three [archived batches](grf_ic_gamma_2.5_nu_001/README.md). Keep new runs
outside that directory since the loader reads every MAT file it finds there.
The new generator evaluates both inputs and targets at the saved coordinates
`x`.
