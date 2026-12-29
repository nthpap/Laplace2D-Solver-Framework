<div align="center">

<h1>Laplace2D Solver Framework</h1>

<p><strong>Numerical Solution of Two-Dimensional Laplace Problems Using the Finite Difference Method</strong><br>
<em>Development of a Computational Framework and Comparative Evaluation of Numerical Solvers</em></p>

<img src="assets/readme-banner.svg" alt="Abstract contour lines in navy, teal and gold" width="100%">

<p>
<img src="https://img.shields.io/badge/Language-MATLAB-1B2B3A" alt="Language: MATLAB">
<img src="https://img.shields.io/badge/Method-Finite%20Differences-285B62" alt="Finite differences">
<img src="https://img.shields.io/badge/License-All%20Rights%20Reserved-555555" alt="All rights reserved">
</p>

</div>

## Overview

Laplace2D Solver Framework is a modular MATLAB application for solving and comparing numerical approaches to two-dimensional Laplace boundary value problems. It brings together problem configuration, finite difference discretization, linear system solution, numerical analysis and visualization.

Developed as part of a special study at the University of Western Macedonia, Department of Electrical and Computer Engineering.

## Features

- Rectangular domains with uniform structured grids and a five-point stencil.
- Dirichlet, Neumann and mixed Dirichlet–Neumann boundary conditions.
- Six direct and iterative linear system solvers.
- Manual and Preset execution modes through a graphical interface.
- Residual analysis, solver timings and iteration counts where applicable.
- Grid refinement studies, observed convergence order, and 2D and 3D solution plots.

## Example — Mixed Boundary Conditions

The example below solves the Laplace equation on the unit square with zero Dirichlet values on the left and right boundaries and prescribed outward normal derivatives on the bottom and top boundaries.

```math
\frac{\partial^2 u}{\partial x^2}+\frac{\partial^2 u}{\partial y^2}=0,
\qquad (x,y)\in(0,1)^2.
```

The boundary data are

```math
\begin{cases}
u(0,y)=0, & \text{on } x=0,\\[4pt]
u(1,y)=0, & \text{on } x=1,\\[4pt]
\dfrac{\partial u}{\partial n}(x,0)=\pi\tanh(\pi/2)\sin(\pi x),
& \text{on } y=0,\\[4pt]
\dfrac{\partial u}{\partial n}(x,1)=\pi\tanh(\pi/2)\sin(\pi x),
& \text{on } y=1.
\end{cases}
```

<div align="center">
  <h3>Numerical Solution</h3>
  <table>
    <tr>
      <td align="center"><img src="assets/mixed_3d.png" alt="Three-dimensional numerical solution of the mixed Laplace problem" width="420"></td>
      <td align="center"><img src="assets/mixed_2d.png" alt="Two-dimensional contour plot of the mixed Laplace solution" width="300"></td>
    </tr>
    <tr>
      <td align="center"><em>3D surface</em></td>
      <td align="center"><em>2D contours</em></td>
    </tr>
  </table>
</div>

### Grid Refinement

The Backslash solver is used as the reference method for the grid refinement study. Solutions on successive grids are compared at common nodes. The observed order is estimated from successive maximum differences.

<div align="center">
  <img src="assets/mixed_grid.png" alt="Differences between solutions on successive mixed-problem grids" width="850">
  <p><em>Differences between successive grid solutions</em></p>
  <img src="assets/mixed_coverage.png" alt="Observed convergence order approaching two under grid refinement" width="850">
  <p><em>Observed convergence order</em></p>
</div>

These plots show refinement behavior. Differences between successive numerical solutions do not directly measure the error relative to an exact solution.

## Numerical Methods

Discretization yields a sparse linear system `A*u = b`. The available solvers are grouped below.

| Direct methods | Iterative methods |
| :---: | :---: |
| MATLAB Backslash | Jacobi |
| Gaussian elimination with partial pivoting | Gauss–Seidel |
| LU factorization | Successive over-relaxation (SOR) |

For a pure Neumann problem, the framework checks discrete compatibility and imposes a zero arithmetic mean through an augmented system.

## Getting Started

### Requirements

- MATLAB with graphical interface support.
- The complete project directory, with its folder structure intact.

### Launch

1. Download and extract the repository, or clone it.
2. Open MATLAB and set the Current Folder to the directory containing `main.m`.
3. Enter the following in the MATLAB Command Window.

```matlab
main
```

The application adds the project folders to the MATLAB path and opens the configuration window.

### Configure and run

Set the domain dimensions and choose the boundary condition on each side. Expressions on the left and right use `y`; expressions on the bottom and top use `x`.

- **Manual** runs one selected solver on one selected grid.
- **Preset** runs all six solvers at grid resolutions 10, 20, 40, 80 and 160 and performs a grid refinement study using Backslash.

For pure Neumann problems, use Manual mode with a direct solver. The current iterative implementations are not suitable for the augmented system used for the zero-mean constraint.

## Numerical Analysis

The residual `r = A*u - b` measures how well the computed vector satisfies the assembled linear system. A small residual alone does not establish a small error relative to the analytical solution.

Solver timings depend on the hardware, MATLAB environment and implementation. For pure Neumann problems, solver timing also includes the special handling of the augmented system.

## Project Structure

```text
Laplace2D-Solver-Framework/
├── main.m                                  Launches the MATLAB application
├── configuration/                          Defines the problem and its boundaries
│   ├── create_problem.m                    Creates the problem definition
│   ├── set_boundary_conditions.m           Assigns conditions to each side
│   └── get_boundary_type.m                  Identifies the boundary configuration
├── discretization/                         Builds the grid and linear system
│   ├── create_grid.m                       Generates the structured grid
│   ├── number_interior_nodes.m             Indexes interior unknowns
│   ├── assemble_system.m                   Assembles the sparse system
│   ├── assemble_boundary_contribution.m   Adds boundary contributions
│   └── reconstruct_solution.m              Reconstructs the solution field
├── solvers/                                Solves the linear system
│   ├── direct/                             Direct solvers
│   │   ├── solve_backslash.m                Uses MATLAB Backslash
│   │   ├── solve_gaussian.m                 Performs Gaussian elimination
│   │   └── solve_lu.m                       Uses LU factorization
│   ├── iterative/                          Iterative solvers
│   │   ├── solve_jacobi.m                   Implements Jacobi iteration
│   │   ├── solve_gauss_seidel.m             Implements Gauss–Seidel iteration
│   │   └── solve_sor.m                      Implements SOR
│   └── solve_system.m                      Selects the solver and handles Neumann constraints
├── analysis/                               Evaluates numerical results
│   ├── compute_residual.m                  Computes residual metrics
│   ├── compute_performance.m               Organizes execution times
│   ├── grid_convergence_study.m            Compares successive grids
│   └── solver_comparison.m                 Organizes solver comparisons
├── visualization/                          Plots solutions and refinement results
│   ├── plot_solution_3d.m                   Plots the solution surface
│   ├── plot_solution_2d.m                   Plots solution contours
│   └── plot_grid_convergence.m             Plots grid refinement results
├── interface/                              Provides the graphical interface
│   ├── main_app.m                          Coordinates the application windows
│   ├── create_main_window.m                Creates the main window
│   ├── create_configuration_screen.m       Creates the configuration screen
│   ├── create_results_screen.m             Creates the results screen
│   ├── validate_configuration.m            Validates the problem configuration
│   └── run_simulation.m                    Coordinates numerical runs
├── tests/                                  Contains test and diagnostic scripts
│   ├── test_dirichlet.m                    Tests a Dirichlet problem
│   ├── test_Neumann.m                      Checks Neumann system properties
│   └── test_configuration_validation.m     Tests configuration validation
├── assets/                                 Stores README graphics and mixed-problem plots
├── docs/                                   Contains the accompanying special study
├── CITATION.cff                            Provides academic citation metadata
├── LICENSE                                 Defines copyright and usage terms
└── README.md                               Introduces the project and explains its use
```

The `tests/` directory contains Dirichlet, Neumann and configuration-validation examples.

## Academic Study

The accompanying study presents the mathematical background, implementation and numerical results. It retains its own copyright notice.

[Read the Special Study (PDF)](docs/Laplace2D_Solver_Framework_Special_Study.pdf)

## Author and Academic Context

**Author** — Nikolaos Theodoros Papadopoulos  
**Academic Supervisor** — Dr. Theodoros Zygiridis  
**University** — University of Western Macedonia  
**Department** — Electrical and Computer Engineering

## Citation

Use **Cite this repository** on GitHub or see [CITATION.cff](CITATION.cff) when referencing the framework in academic work.

## License

All rights reserved. Use, reproduction, modification or redistribution of the code requires prior written permission from the copyright holder. See [LICENSE](LICENSE).

For permission inquiries, contact [nthpapadopoulos@gmail.com](mailto:nthpapadopoulos@gmail.com).
