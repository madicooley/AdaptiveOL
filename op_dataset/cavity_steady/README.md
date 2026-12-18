# 2D lid-driven cavity flow

Used in Section 7.2 of the paper.

## Getting the data

The dataset files are not included in this repository. We use the
version from Sharma and Shankar (2025), *Ensemble and Mixture-of-Experts
DeepONets for Operator Learning*, which follows the steady cavity flow case of
[Lu et al. (2022)](https://doi.org/10.1016/j.cma.2022.114778), Section 5.7, Case A.

- Code: [ShankarLab/ensemble-deeponet](https://github.com/ShankarLab/ensemble-deeponet)
- Paper: [OpenReview](https://openreview.net/forum?id=MGdydNfWzQ) · [arXiv:2405.11907](https://arxiv.org/abs/2405.11907)

The upstream repository contains the code but not the data files, and its
README refers readers to the paper for the datasets. To request the files,
contact the paper's authors or open an issue on the upstream repository.

Place the files in this directory (`op_dataset/cavity_steady/`), keeping these names:

| File | Variables | Contents |
| --- | --- | --- |
| `Cavity_Flow.mat` | `u_bc`, `u_data`, `v_data`, `x_2d`, `y_2d` | 100 training samples: lid velocity, velocity components, and grid coordinates |
| `Cavity_Flow_Test.mat` | `u_bc`, `u_data`, `v_data`, `x_2d`, `y_2d` | 10 test samples, same layout |

Then run [`vis_cavity_data.ipynb`](vis_cavity_data.ipynb) from this directory to check that they load.

## Citation

If you use this dataset, please cite both papers:

```bibtex
@article{SharmaShankar2025ensembledeeponet,
  title   = {Ensemble and Mixture-of-Experts DeepONets For Operator Learning},
  author  = {Sharma, Ramansh and Shankar, Varun},
  journal = {Transactions on Machine Learning Research},
  url     = {https://openreview.net/forum?id=MGdydNfWzQ},
  year    = {2025}
}

@article{lu2022comprehensive,
  title   = {A comprehensive and fair comparison of two neural operators (with practical extensions) based on FAIR data},
  author  = {Lu, Lu and Meng, Xuhui and Cai, Shengze and Mao, Zhiping and Goswami, Somdatta and Zhang, Zhongqiang and Karniadakis, George Em},
  journal = {Computer Methods in Applied Mechanics and Engineering},
  volume  = {393},
  pages   = {114778},
  year    = {2022}
}
```
