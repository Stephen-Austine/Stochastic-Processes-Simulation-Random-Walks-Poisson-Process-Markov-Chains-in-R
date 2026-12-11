# Stochastic Processes in R

Simulation examples for random walks, Poisson processes, renewal processes, and
discrete-time Markov chains. The project uses short, readable R scripts to
illustrate how stochastic-process models can be represented, simulated, and
visualized.

**Author:** [Stephen Austine](https://github.com/Stephen-Austine)  
**Language:** R  
**License:** MIT

> If you find this repository useful, please star it and reference this
> repository when sharing or adapting the work. This is an attribution and
> community request; the permissions and conditions for reuse are defined by
> the MIT License below and in [`LICENSE`](LICENSE).

## Contents

- [Project overview](#project-overview)
- [Topics and concepts](#topics-and-concepts)
- [Visual results](#visual-results)
- [Repository layout](#repository-layout)
- [Script reference](#script-reference)
- [Requirements](#requirements)
- [Installation](#installation)
- [Running the examples](#running-the-examples)
- [Recreating the figures](#recreating-the-figures)
- [Reproducibility](#reproducibility)
- [Current limitations](#current-limitations)
- [Contributing](#contributing)
- [Citation and attribution](#citation-and-attribution)
- [License](#license)

## Project overview

Stochastic processes describe systems whose states evolve over time with some
element of randomness. This repository brings several fundamental models
together in small R examples:

- One-dimensional random walks with symmetric or configurable step
  probabilities.
- A Poisson-process simulation based on exponentially distributed waiting
  times.
- Discrete-time Markov chains represented by transition matrices.
- Matrix powers and probability distributions propagated over multiple steps.
- Figure-generation code for transition matrices and a Markov-chain
  convergence illustration.

The examples are designed to be inspected and modified. Change a parameter,
run a script again, and compare the resulting path, event times, or state
probabilities.

## Topics and concepts

### One-dimensional random walks

A one-dimensional random walk is formed by adding successive increments to a
current position. In the symmetric example, each increment is either `-1` or
`+1` with equal probability. The biased-walk script exposes the probability
`p` of an upward step; the downward-step probability is `1 - p`.

The simulated path is useful for exploring how the number of steps and the
upward-step probability affect the trajectory. The scripts use `set.seed()`
so their example paths can be reproduced.

### Poisson process

A Poisson process with rate `lambda` can be simulated by drawing independent
exponential inter-arrival times and taking their cumulative sums. Each
cumulative sum is an event time. The rate parameter controls the expected
number of events per unit time.

The repository includes an initial Poisson-process example, but that script
currently contains syntax and transcription errors. See
[Current limitations](#current-limitations) before attempting to run it.

### Discrete-time Markov chains

A Markov chain is specified by a transition matrix `P`. In these examples,
rows represent the current state and columns represent the next state. Each
row is a probability distribution and should sum to one.

Mathematically, for a row-vector initial distribution `v`, the distribution
after `n` steps is `v P^n`. In R, calculate the matrix power with repeated
matrix multiplication (the `^` operator is element-wise):

```r
P_n <- diag(nrow(P))
for (i in seq_len(n)) P_n <- P_n %*% P
v_n <- v %*% P_n
```

For example, `P %*% P` computes the two-step transition matrix. The scripts
demonstrate this calculation using two- and three-state chains.

## Visual results

The following images are included in the repository. The random-walk images
are saved example outputs; the Markov-chain images can be regenerated with
[`figures/make_figures.R`](figures/make_figures.R).

### Random walks

![Example random walk with 20 positions](images/random_walk_20_steps.png)

*A sample path from a one-dimensional walk with 20 positions.*

![Example symmetric one-dimensional random walk with 40 steps](images/random_walk_40_steps.png)

*A sample path from a symmetric one-dimensional walk, with the origin marked.*

### Markov chains

![One-step and three-step transition matrices for a three-state Markov chain](images/markov_chain_transition_matrices.png)

*Heatmaps of the transition matrix `P` and its three-step matrix `P^3`. Rows
show the starting state; columns show the destination state.*

![Evolution of a three-state distribution over successive steps](images/markov_chain_convergence.png)

*The state probabilities over 16 steps, starting from the distribution
`(0.30, 0.45, 0.25)`. The plot illustrates convergence for the transition
matrix used by the figure-generation script.*

## Repository layout

```text
.
├── figures/
│   └── make_figures.R
├── images/
│   ├── markov_chain_convergence.png
│   ├── markov_chain_transition_matrices.png
│   ├── random_walk_20_steps.png
│   └── random_walk_40_steps.png
├── scripts/
│   ├── markov_chain_matrix_cubed.R
│   ├── markov_chain_three_step_transition.R
│   ├── markov_chain_time_homogeneous_example.R
│   ├── markov_chain_two_state_distribution.R
│   ├── poisson_process_simulation.R
│   ├── random_walk_biased_steps.R
│   ├── random_walk_symmetric_1d.R
│   └── renewal_process_notes.R
├── install_packages.R
├── LICENSE
└── README.md
```

## Script reference

Run each example from the repository root unless noted otherwise.

| File | Description |
|---|---|
| [`scripts/random_walk_biased_steps.R`](scripts/random_walk_biased_steps.R) | Simulates and plots a walk with configurable upward-step probability `p`. The number of positions is controlled by `n_steps`. |
| [`scripts/random_walk_symmetric_1d.R`](scripts/random_walk_symmetric_1d.R) | Simulates a symmetric walk from the origin and plots its path with a reference line at zero. |
| [`scripts/poisson_process_simulation.R`](scripts/poisson_process_simulation.R) | Intended to simulate and plot event times from exponential waiting times; currently needs syntax repairs before it can run. |
| [`scripts/markov_chain_matrix_cubed.R`](scripts/markov_chain_matrix_cubed.R) | Defines a three-state transition matrix, computes `P %*% P %*% P`, and prints the three-step transition matrix. |
| [`scripts/markov_chain_three_step_transition.R`](scripts/markov_chain_three_step_transition.R) | Defines a three-state chain, computes and prints `P^2`, and propagates an initial row-vector distribution through two steps. |
| [`scripts/markov_chain_time_homogeneous_example.R`](scripts/markov_chain_time_homogeneous_example.R) | Uses one fixed transition matrix at every step and prints its three-step transition matrix. |
| [`scripts/markov_chain_two_state_distribution.R`](scripts/markov_chain_two_state_distribution.R) | Defines a two-state chain and calculates the distribution after one transition. |
| [`scripts/renewal_process_notes.R`](scripts/renewal_process_notes.R) | Placeholder for a future renewal-process example; it does not yet implement a simulation. |
| [`figures/make_figures.R`](figures/make_figures.R) | Generates the transition-matrix heatmaps and state-probability plot in `images/`. |
| [`install_packages.R`](install_packages.R) | Installs any missing CRAN packages used by the figure-generation workflow. |

## Requirements

- R 4.2 or newer is recommended.
- Base R is sufficient for the random-walk and Markov-chain script examples.
- The figure-generation script uses the CRAN packages `ggplot2`,
  `gridExtra`, and `reshape2`.
- No external datasets are required; the examples use simulated or
  explicitly defined values.

RStudio is optional. The examples can also be run from an R console or with
`Rscript`.

## Installation

Clone the repository and move into its directory:

```sh
git clone https://github.com/Stephen-Austine/Stochastic-Processes-Simulation-Random-Walks-Poisson-Process-Markov-Chains-in-R.git
cd Stochastic-Processes-Simulation-Random-Walks-Poisson-Process-Markov-Chains-in-R
```

Install the packages used to recreate the figures:

```sh
Rscript install_packages.R
```

The installer checks which packages are already present and installs only
missing packages. It requires access to a CRAN mirror when packages need to be
downloaded.

## Running the examples

Run an individual script from the project root:

```sh
Rscript scripts/random_walk_biased_steps.R
Rscript scripts/random_walk_symmetric_1d.R
Rscript scripts/markov_chain_matrix_cubed.R
Rscript scripts/markov_chain_three_step_transition.R
Rscript scripts/markov_chain_time_homogeneous_example.R
Rscript scripts/markov_chain_two_state_distribution.R
```

Alternatively, open an R session in the project root and source a script:

```r
source("scripts/random_walk_symmetric_1d.R")
```

The scripts print matrix results to the console and open plots in the active
graphics device. To experiment with the models, edit the parameters near the
beginning of each script. For random walks, try changing `n_steps`, `p`, or
the random seed. For Markov chains, change the entries in `P` and the initial
distribution, ensuring that every transition-matrix row contains valid
probabilities summing to one.

## Recreating the figures

After installing the figure packages, run:

```sh
Rscript figures/make_figures.R
```

The script writes the Markov-chain figures to `images/`, creating that
directory if needed. To write figures to a different directory, set the `OUT`
environment variable:

```sh
OUT=output Rscript figures/make_figures.R
```

The random-walk PNG files are included as existing example outputs; the
figure-generation script does not recreate those two images.

## Reproducibility

The random-walk scripts set explicit random seeds before sampling. This makes
their example paths repeatable with the same R behavior and code. If you
change the seed, parameters, or simulation logic, the generated paths will
change.

The Markov-chain calculations are deterministic: given the same transition
matrix and initial distribution, matrix multiplication produces the same
probabilities.

## Current limitations

- `scripts/poisson_process_simulation.R` contains malformed assignment arrows,
  invalid identifiers, and incomplete plot arguments. It is included as a
  starting point, but is not currently executable as-is.
- `scripts/renewal_process_notes.R` is only a placeholder.
- The random-walk plot title in `scripts/random_walk_biased_steps.R` does not
  dynamically reflect the default `p` value. The parameter value in the code
  is the one used by the simulation.
- The Markov-chain convergence figure depicts successive distributions for
  the matrix in `figures/make_figures.R`; it is a visual illustration rather
  than a numerical report of a separately solved stationary distribution.

## Contributing

Suggestions, corrections, and improvements are welcome. When contributing:

1. Keep each example focused and make model parameters easy to locate.
2. Use clear state, probability, and time-step names.
3. Set a random seed when an example depends on random sampling and a
   reproducible illustration is useful.
4. Ensure transition probabilities are valid and document the orientation of
   transition matrices.
5. Update this README if scripts, dependencies, or generated figures change.

## Citation and attribution

If you use or adapt this project, please star the repository and cite or link
to the source:

> Stephen Austine. *Stochastic Processes in R*. GitHub repository:
> <https://github.com/Stephen-Austine/Stochastic-Processes-Simulation-Random-Walks-Poisson-Process-Markov-Chains-in-R>.

Please also retain the copyright and license notice when redistributing
copies or substantial portions of the software, as described in the MIT
License. The request to star or reference the repository is not an additional
legal condition of that license.

## License

Copyright (c) 2026 Stephen Austine

This project is licensed under the MIT License. See [`LICENSE`](LICENSE) for
the complete license text. The MIT License permits use, copying, modification,
merging, publication, distribution, sublicensing, and sale of copies, subject
to retaining the copyright and permission notice.

If you use this project, I appreciate a GitHub star and a reference to this
repository. These are appreciated forms of support and attribution, not extra
conditions imposed by the MIT License.
