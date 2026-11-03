# AdaptiveOL

Code accompanying **Localized Operator Learning with Adaptive Partition-of-Unity Mixture-of-Expert Networks**.

This work introduces **HiRefPOU**, a neural operator architecture combining learned partition-of-unity gates, local expert networks, and nested spatial partitions. We study this approach in DeepONets and explore partition-of-unity extensions of Fourier neural operators.

## Paper

Madison Cooley, Ramansh Sharma, Shandian Zhe, Robert M. Kirby, and Varun Shankar.

[Paper and reviews on OpenReview](https://openreview.net/forum?id=ccEY1fZ5gA)

## Experiments

- Lid-driven cavity flow
- Two- and three-dimensional reaction–diffusion
- Standard and full-field Burgers equations
- Kuramoto–Sivashinsky equation
- A supporting physics-informed Darcy flow experiment

## Implementation

The models are implemented in Python using JAX, Haiku, and Optax.

## Documentation

Installation instructions, dataset preparation details, and examples for running the experiments will be added.
