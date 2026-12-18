# Localized Operator Learning with Adaptive Partition-of-Unity Mixture-of-Expert Networks

> **Localized Operator Learning with Adaptive Partition-of-Unity Mixture-of-Expert Networks**
> Madison Cooley, Ramansh Sharma, Shandian Zhe, Robert M. Kirby, Varun Shankar
> *Transactions on Machine Learning Research*, 2026 · [OpenReview](https://openreview.net/forum?id=ccEY1fZ5gA)

DeepONets and FNOs often struggle with PDEs that have sharp interfaces,
heterogeneous coefficients, or localized multiscale structure. HiRefPOU
addresses this with smooth, learned spatial partitions that blend the outputs
of local expert networks. Its partitions can be nested in a parent–child
hierarchy of one, two, or three levels (1L, 2L, 3L). The paper builds HiRefPOU
into DeepONets and applies the same partition-of-unity (POU) idea to FNOs.


## Benchmarks

Each folder in [`op_dataset/`](op_dataset) has a README with the problem setup
and file formats, and a notebook that plots the data.

| Benchmark | Paper | Operator | Train / test | Data |
| --- | --- | --- | --- | --- |
| [Lid-driven cavity flow](op_dataset/cavity_steady) | §7.2 | lid velocity → steady velocity field | 100 / 10 | External, request from authors |
| [2D reaction–diffusion](op_dataset/diffrec) | §7.3 | initial condition → final-time solution | 1,000 / 200 | External, request from authors |
| [3D reaction–diffusion](op_dataset/diffrec_3d) | §7.4 | initial condition → final-time solution | 1,000 / 200 | External, request from authors |
| [Burgers](op_dataset/burgers) | §7.5 | initial condition → final-time solution | 1,000 / 200 | Included |
| [Full-field Burgers](op_dataset/burgers_v2) | §7.6 | initial condition → space–time solution | 1,000 / 200 | Generate with MATLAB |
| [Kuramoto–Sivashinsky](op_dataset/kuramoto_siv) | §7.7 | initial condition → space–time solution | 1,000 / 200 | Generate with MATLAB |

The external datasets come from
[Sharma and Shankar (2025)](https://openreview.net/forum?id=MGdydNfWzQ). The
cavity flow case follows
[Lu et al. (2022)](https://doi.org/10.1016/j.cma.2022.114778). The folder
READMEs list the files you need and where to put them.

## Getting started

### Generate data

The generators need MATLAB. The two Burgers generators also need
[Chebfun](https://www.chebfun.org/) on the MATLAB path. Run each one from its
own folder, starting with a couple of samples as a check:

```matlab
% in op_dataset/burgers_v2
gen_burgers_hier_3L(2, 'burgers_full_field_smoke.mat');   % quick check
gen_burgers_hier_3L();                                    % all 1,200 samples

% in op_dataset/kuramoto_siv
gen_ks_hier(2, 'ks_hier_smoke.mat');
gen_ks_hier();
```

The full runs write `burgers_full_field_neg1_to_1.mat` and
`ks_periodic_hierarchical3l_packets_generated.mat`.

### View data

```bash
pip install numpy scipy matplotlib h5py jax torch sympy jupyter
cd op_dataset/burgers
jupyter notebook vis_burgers_data.ipynb
```

Start each notebook from its own folder, since data paths are relative. For
full-field Burgers and Kuramoto–Sivashinsky, set `dataset_path` in the notebook
to the file you generated.


## Citation

```bibtex
@article{cooley2026localized,
  title   = {Localized Operator Learning with Adaptive Partition-of-Unity Mixture-of-Expert Networks},
  author  = {Cooley, Madison and Sharma, Ramansh and Zhe, Shandian and Kirby, Robert M. and Shankar, Varun},
  journal = {Transactions on Machine Learning Research},
  year    = {2026},
  url     = {https://openreview.net/forum?id=ccEY1fZ5gA}
}
```

If you use the cavity flow or reaction–diffusion data, please also cite the
original sources listed in those folders.
