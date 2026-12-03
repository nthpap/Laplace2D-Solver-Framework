
clear;
clc;

%% Problem parameters

Lx = 1;
Ly = 1;

M = 20;
N = 20;

%% Create problem
test_folder = fileparts(mfilename('fullpath'));
project_root = fileparts(test_folder);

addpath(genpath(project_root));

problem = create_problem(Lx, Ly, M, N);

%% Define boundary conditions

problem = set_boundary_conditions(problem, ...
    'left', 'Dirichlet', @(y) 0);

problem = set_boundary_conditions(problem, ...
    'right', 'Dirichlet', @(y) 0);

problem = set_boundary_conditions(problem, ...
    'bottom', 'Dirichlet', @(x) 0);

problem = set_boundary_conditions(problem, ...
    'top', 'Dirichlet', @(x) sin(pi*x));

%% Create grid

grid = create_grid(problem);

%% Number interior nodes

grid = number_interior_nodes(problem, grid);

%% Assemble linear system

[A, b] = assemble_system(problem, grid);

%% Solve linear system

u = solve_backslash(A, b);

%% Reconstruct solution

U = reconstruct_solution(problem, grid, u);

%% Analytical solution

U_exact = sinh(pi*grid.Y) ./ sinh(pi) .* sin(pi*grid.X);

%% Compute error

E = abs(U - U_exact);

Emax = max(E(:));

fprintf('Maximum absolute error: %.8e\n', Emax);

%% Visualize numerical solution

figure;

surf(grid.X, grid.Y, U);

xlabel('x');
ylabel('y');
zlabel('u(x,y)');

title('Numerical Solution - Dirichlet');

colorbar;
shading interp;

%% Visualize absolute error

figure;

surf(grid.X, grid.Y, E);

xlabel('x');
ylabel('y');
zlabel('Absolute Error');

title('Absolute Error');

colorbar;
shading interp;
