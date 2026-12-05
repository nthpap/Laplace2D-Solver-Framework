
# Laplace2D Solver Framework

**A Modular MATLAB Framework for the Numerical Solution of the Two-Dimensional Laplace Equation**

## Overview

Laplace2D Solver Framework is a modular and extensible MATLAB-based software project dedicated to the numerical solution of two-dimensional Laplace boundary value problems in rectangular computational domains.

The framework provides a structured computational environment covering the main stages of the numerical solution process: problem definition, computational grid generation, finite difference discretization, sparse linear system assembly, numerical solution, numerical analysis, and visualization.

Rather than focusing on a single numerical algorithm, the framework integrates multiple direct and iterative methods within a unified architecture, facilitating systematic numerical experimentation, algorithmic comparison, and future extensions.

## Mathematical Formulation

The governing equation is the two-dimensional Laplace equation:

$$
\nabla^2 u =
\frac{\partial^2 u}{\partial x^2}
+
\frac{\partial^2 u}{\partial y^2}
=0,
\qquad (x,y)\in\Omega.
$$

where $\Omega$ is a rectangular computational domain.

The problem is supplemented by appropriate boundary conditions prescribed along the boundary $\partial\Omega$.

The implementation focuses on rectangular domains, uniform structured grids, and the five-point finite difference discretization.

### Finite Difference Discretization

For an interior grid point $(i,j)$, the five-point finite difference approximation is:

$$
\frac{u_{i+1,j}-2u_{i,j}+u_{i-1,j}}{h_x^2}
+
\frac{u_{i,j+1}-2u_{i,j}+u_{i,j-1}}{h_y^2}
=0.
$$

For a uniform grid with $h_x=h_y=h$, this reduces to:

$$
u_{i+1,j}+u_{i-1,j}
+u_{i,j+1}+u_{i,j-1}
-4u_{i,j}=0.
$$

The discretization produces a sparse linear system:

$$
A\mathbf{u}=\mathbf{b},
$$

where $A$ is the coefficient matrix, $\mathbf{u}$ contains the unknown interior nodal values, and $\mathbf{b}$ incorporates contributions from the prescribed boundary conditions.

## Main Objectives

The framework is designed around the following objectives:

- **Problem Definition:** Flexible configuration of computational domains, grid parameters, and boundary conditions.
- **Grid Generation:** Construction and management of structured computational grids.
- **Numerical Discretization:** Implementation of finite difference schemes for approximating the governing partial differential equation.
- **Sparse Linear System Assembly:** Construction of the resulting algebraic systems, exploiting their sparse structure.
- **Numerical Solvers:** Implementation and integration of multiple direct and iterative methods through a common solver interface.
- **Numerical Analysis:** Investigation of residuals, numerical differences, grid refinement behavior, and computational performance.
- **Visualization:** Graphical representation of numerical solutions and comparative results.
- **Extensibility:** Modular design that facilitates the integration of additional numerical methods and computational capabilities.

## Software Architecture

The framework follows a modular architecture, separating problem configuration, discretization, numerical solution, analysis, and visualization into independent components.

```
Laplace2D-Solver-Framework/
│
├── configuration/
│   ├── create_problem.m
│   ├── set_boundary_conditions.m
│   └── get_boundary_type.m
│
├── discretization/
│   ├── create_grid.m
│   ├── number_interior_nodes.m
│   ├── assemble_boundary_contribution.m
│   ├── assemble_system.m
│   └── reconstruct_solution.m
│
├── solvers/
│   ├── direct/
│   │   ├── solve_backslash.m
│   │   ├── solve_gaussian.m
│   │   └── solve_lu.m
│   │
│   ├── iterative/
│   │   ├── solve_jacobi.m
│   │   ├── solve_gauss_seidel.m
│   │   └── solve_sor.m
│   │
│   └── solve_system.m
│
├── analysis/
│   ├── compute_exact_solution.m
│   ├── compute_error.m
│   ├── compute_residual.m
│   ├── compute_performance.m
│   ├── grid_convergence_study.m
│   ├── solver_comparison.m
│   └── convergence_study.m
│
├── visualization/
│   ├── plot_solution_3d.m
│   ├── plot_solution_2d.m
│   ├── plot_residual.m
│   ├── plot_performance.m
│   ├── plot_grid_convergence.m
│   ├── plot_solver_comparison.m
│   └── plot_results.m
│
├── interface/
│
├── tests/
│
├── main.m
├── .gitignore
└── README.md
```

### Architectural Components

- **Configuration:** Defines the computational problem, domain, grid parameters, and boundary conditions. It also provides utilities for identifying the boundary-condition configuration.
- **Discretization:** Generates the computational grid, numbers interior nodes, assembles the sparse linear system, incorporates boundary contributions, and reconstructs the numerical solution.
- **Solvers:** Contains independent implementations of direct and iterative algorithms. A central dispatcher provides a unified mechanism for selecting and executing the desired solver.
- **Analysis:** Provides independent functions for evaluating residuals, computational performance, grid refinement behavior, solver comparisons, and analytical benchmark errors.
- **Visualization:** Provides graphical representations of numerical solutions and analysis results.
- **Interface:** Reserved for the future user-facing interface.
- **Tests:** Contains tests for the verification of individual computational components.

The analysis functions are designed to operate on computed data and solver results rather than independently executing numerical solvers.

## Implemented Numerical Methods

The framework includes six numerical approaches, organized into two categories.

### Direct Methods

- **MATLAB Backslash Operator:** Solution using MATLAB's built-in linear system solver.
- **Gaussian Elimination:** Custom implementation of Gaussian elimination with partial pivoting.
- **LU Decomposition:** Custom implementation based on LU factorization.

### Iterative Methods

- **Jacobi Method:** Iterative solution based on the diagonal splitting of the coefficient matrix.
- **Gauss–Seidel Method:** Successive iterative updates using the most recently computed unknown values.
- **Successive Over-Relaxation (SOR):** Extension of Gauss–Seidel incorporating a relaxation parameter $\omega$ to potentially accelerate convergence.

The iterative solvers employ a prescribed convergence tolerance and maximum iteration limit. The SOR implementation uses a relaxation parameter.

### Solver Dispatcher

The central `solve_system.m` function provides a unified interface for selecting and executing the requested numerical method.

It also includes special handling for pure Neumann boundary configurations through compatibility checking and the imposition of a zero-mean constraint using an augmented linear system.

## Numerical Analysis and Verification

The analysis module is organized into independent evaluation functions.

### Residual Analysis

The `compute_residual.m` function evaluates the residual vector:

$$
\mathbf{r}=A\mathbf{u}-\mathbf{b}.
$$

It provides three residual metrics:

- Absolute residual.
- Relative residual.
- Maximum absolute residual.

These quantities evaluate how accurately the computed solution satisfies the assembled algebraic system.

### Computational Performance

The `compute_performance.m` function organizes execution-time measurements into:

- Assembly time.
- Solver execution time.
- Total execution time.

The function receives the measured times as inputs and returns the corresponding performance information.

### Grid Convergence Study

The `grid_convergence_study.m` function investigates the behavior of numerical solutions under successive grid refinements.

The current implementation uses the grid sequence:

$$
N=[10,\ 20,\ 40,\ 80,\ 160].
$$

Consecutive numerical solutions are compared at common grid nodes, taking advantage of the nested structure of the grids.

The analysis evaluates:

- Absolute difference between successive solutions.
- Relative difference.
- Maximum difference.
- Observed order based on successive maximum differences.

These comparisons provide information about numerical stabilization and refinement behavior. They do not directly represent the true numerical error or independently establish convergence to the exact solution.

### Solver Comparison

The `solver_comparison.m` function organizes and compares previously computed solver results.

The comparison includes:

- Solver execution time.
- Number of iterations, where applicable.
- Absolute residual.
- Relative residual.
- Maximum residual.

The function does not execute numerical solvers or independently calculate performance and residual metrics. It receives the corresponding results as inputs and returns an organized comparison structure.

### Analytical Verification

Analytical solutions and error calculations are retained for benchmark problems where an exact solution is available.

The initial benchmark problem uses Dirichlet boundary conditions and has the analytical solution:

$$
u(x,y)=
\frac{\sinh(\pi y)}{\sinh(\pi)}
\sin(\pi x),
\qquad (x,y)\in[0,1]^2.
$$

The corresponding analytical evaluation and error computation functions provide a reference for verifying numerical implementations.

Analytical error evaluation is intended for benchmark verification and is not required for the general operation of the framework.

## Visualization

The visualization module supports graphical representations of numerical solutions and is intended to provide:

- Three-dimensional surface representations of numerical solutions.
- Comparative visualization of solution fields.
- Graphical presentation of numerical analysis results.
- Grid refinement and solver comparison plots.

Additional visualization capabilities will be developed alongside the user interface.

## Current Development Status

**The project is under active development.**

The computational framework has been implemented and is undergoing continued development and verification.

### Implemented Capabilities

- Configuration of rectangular computational domains.
- Boundary-condition configuration and identification.
- Dirichlet and Neumann boundary-condition handling.
- Generation of uniform structured computational grids.
- Interior-node numbering.
- Sparse matrix assembly using the five-point finite difference scheme.
- Boundary contribution assembly.
- Reconstruction of numerical solutions.
- Six direct and iterative linear system solvers.
- Centralized solver selection through a common dispatcher.
- Pure Neumann compatibility checking and zero-mean constraint handling.
- Analytical solution evaluation for benchmark verification.
- Absolute and maximum error computation.
- Residual metric computation.
- Computational execution-time organization.
- Grid refinement comparisons on nested grids.
- Solver comparison data organization.

### Planned Development

The following capabilities are intended for subsequent development stages.

#### Boundary Conditions and Discretization

- Further verification of boundary-condition configurations.
- Additional boundary-condition formulations.
- Higher-order finite difference schemes.
- Alternative discretization formulations.

#### Numerical Solvers

- Further optimization of existing solver implementations.
- Additional direct and iterative algorithms.
- More flexible parameter selection for iterative methods.

#### Numerical Analysis

- Integration of analysis functions into the central execution workflow.
- Systematic evaluation across all implemented solvers.
- Further investigation of grid refinement behavior.
- Additional numerical performance metrics.
- Investigation of iterative solver parameters.

#### Visualization and User Interface

- Consistent comparative plots for multiple solvers.
- Contour plots and spatial solution representations.
- Graphical user interface (GUI) for problem configuration, solver selection, simulation execution, and results inspection.

## Technologies

- **Programming Language:** MATLAB
- **Numerical Methods:** Finite Difference Methods
- **Linear Algebra:** Sparse Matrix Computations
- **Computational Techniques:** Direct and Iterative Linear System Solvers
- **Version Control:** Git and GitHub

## Project Goals

The long-term objective is to develop a comprehensive, modular, and extensible numerical software framework for solving and investigating two-dimensional Laplace boundary value problems.

Beyond obtaining numerical solutions, the framework aims to provide an organized computational environment for implementing, verifying, evaluating, and comparing numerical algorithms.

Its modular architecture is intended to support future extensions in numerical discretization, computational linear algebra, convergence analysis, computational performance evaluation, and scientific visualization.

---

**Project:** Laplace2D Solver Framework  
**Language:** MATLAB  
**Development Status:** Under Active Development