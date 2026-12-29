# Laplace2D Solver Framework

A modular MATLAB framework for the numerical solution and comparative study of two-dimensional Laplace boundary value problems using the finite difference method.

Developed as part of a special study at the University of Western Macedonia, Department of Electrical and Computer Engineering.

## Overview

The framework connects problem configuration, structured grid generation, finite difference discretization, linear system solution, numerical analysis and visualization through a graphical user interface.

It supports rectangular domains and Dirichlet, Neumann and mixed Dirichlet–Neumann boundary conditions. Pure Neumann problems require compatible boundary data and a constraint to fix the additive constant.

## Features

- Uniform structured grids and a five-point finite difference scheme.
- Six linear system solvers, including MATLAB's backslash operator.
- Manual and Preset execution modes.
- Residual metrics, solver timings and iteration counts where applicable.
- Grid refinement studies and graphical comparisons.
- Three-dimensional surfaces and two-dimensional contour plots.

## Getting started

### Requirements

- MATLAB with graphical interface support.
- The complete project directory. Keep the folder structure intact.

### Run the application

1. Download the repository using **Code → Download ZIP** and extract it, or clone the repository.
2. Open MATLAB and set the Current Folder to the directory containing `main.m`.
3. Enter the following in the MATLAB Command Window.

```matlab
main
```

The application adds the project folders to the MATLAB path and opens the configuration window.

### Configure a problem

Set the domain dimensions and specify a boundary condition on each side. Boundary expressions use `y` on the left and right sides and `x` on the bottom and top sides.

For example, on the unit square, choose Dirichlet conditions on all sides and enter `0` on the left, right and bottom, and `sin(pi*x)` on the top.

Choose an execution mode:

- **Manual** runs one selected solver on one selected grid.
- **Preset** runs all six solvers at grid resolutions 10, 20, 40, 80 and 160 and performs a grid refinement study using Backslash.

After execution, inspect the solution plots and the reported numerical metrics in the results interface.

For **pure Neumann** problems, use Manual mode with a direct solver. The current iterative implementations are not suitable for the augmented system used to impose the zero-mean constraint. Preset mode includes iterative solvers and should therefore be used with Dirichlet or mixed problems.

## Numerical methods

The governing equation is

```math
\frac{\partial^2 u}{\partial x^2}+
\frac{\partial^2 u}{\partial y^2}=0.
```

The finite difference discretization produces a sparse linear system `A*u = b`. The available solvers are grouped below.

| Direct methods | Iterative methods |
| --- | --- |
| MATLAB Backslash | Jacobi |
| Gaussian elimination with partial pivoting | Gauss–Seidel |
| LU factorization | Successive over-relaxation (SOR) |

For a pure Neumann problem, the framework checks discrete compatibility and imposes a zero arithmetic mean through an augmented system.

## Interpreting results

The residual `r = A*u - b` measures how well the computed vector satisfies the assembled linear system. A small residual alone does not establish a small error relative to the analytical solution.

The grid refinement study compares solutions at common nodes of successive grids and estimates the observed order from their maximum differences. This provides evidence about refinement behavior. An analytical solution, when available, provides a separate reference for measuring numerical error.

Execution times depend on the hardware, MATLAB environment and implementation. For pure Neumann problems, solver timing also includes the special handling of the augmented system.

## Academic study

The accompanying special study presents the mathematical background, software implementation and numerical results. The study retains its own copyright notice.

[Read the Special Study (PDF)](docs/Laplace2D_Solver_Framework_Special_Study.pdf)

## Project structure

```text
Laplace2D-Solver-Framework/
├── main.m                 Application entry point
├── configuration/         Problem and boundary definitions
├── discretization/        Grid generation and system assembly
├── solvers/
│   ├── direct/            Backslash, Gaussian elimination and LU
│   ├── iterative/         Jacobi, Gauss–Seidel and SOR
│   └── solve_system.m     Solver selection and Neumann handling
├── analysis/              Residuals, timing and grid comparisons
├── visualization/         Solution and refinement plots
├── interface/             Configuration and results windows
├── tests/                 Test and diagnostic scripts
├── docs/                  Accompanying special study
├── CITATION.cff           Academic citation metadata
└── LICENSE                Copyright and usage terms
```

The scripts in `tests/` include Dirichlet, Neumann and configuration-validation examples.

## Author and academic context

**Author** — Nikolaos Theodoros Papadopoulos  
**Academic Supervisor** — Dr. Theodoros Zygiridis  
**University** — University of Western Macedonia  
**Department** — Electrical and Computer Engineering

## Citation

If you refer to the framework in academic work, use the **Cite this repository** option on GitHub or see [CITATION.cff](CITATION.cff).

## License

All rights reserved. No permission to use, reproduce, modify or redistribute the code is granted except by prior written permission from the copyright holder. See [LICENSE](LICENSE) for details.

For permission inquiries, contact [nthpapadopoulos@gmail.com](mailto:nthpapadopoulos@gmail.com).
