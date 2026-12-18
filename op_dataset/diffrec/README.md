# 2D reaction–diffusion

Used in Section 7.3 of the paper.

## Getting the data

The dataset files are not included in this repository. They come from Sharma and
Shankar (2025), *Ensemble and Mixture-of-Experts DeepONets for Operator
Learning*.

- Code: [ShankarLab/ensemble-deeponet](https://github.com/ShankarLab/ensemble-deeponet)
- Paper: [OpenReview](https://openreview.net/forum?id=MGdydNfWzQ) · [arXiv:2405.11907](https://arxiv.org/abs/2405.11907)

The upstream repository contains the code but not the data files, and its
README refers readers to the paper for the datasets. To request the files,
contact the paper's authors or open an issue on the upstream repository.

Place the files in this directory (`op_dataset/diffrec/`), keeping these names:

| File | Variables | Contents |
| --- | --- | --- |
| `gamma.mat` | `gamma_vec` | Initial conditions (operator input) |
| `X.mat` | `X` | 2,207 spatial points |
| `c_end.mat` | `c1` | Solutions at the final time (operator output) |

The first 1,000 samples are used for training and the next 200 for testing.

Then run [`vis_2d_diffrec_data.ipynb`](vis_2d_diffrec_data.ipynb) from this directory to check that they load.

## Citation

If you use this dataset, please cite the original paper:

```bibtex
@article{SharmaShankar2025ensembledeeponet,
  title   = {Ensemble and Mixture-of-Experts DeepONets For Operator Learning},
  author  = {Sharma, Ramansh and Shankar, Varun},
  journal = {Transactions on Machine Learning Research},
  url     = {https://openreview.net/forum?id=MGdydNfWzQ},
  year    = {2025}
}
```
