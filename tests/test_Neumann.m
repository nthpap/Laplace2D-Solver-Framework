clear;
clc;

%% Add project folders to MATLAB path

test_folder = fileparts(mfilename('fullpath'));
project_root = fileparts(test_folder);

addpath(genpath(project_root));

%% Problem parameters

Lx = 1;
Ly = 1;

M = 30;
N = 30;

%% Create problem

problem = create_problem(Lx, Ly, M, N);

%% Define Neumann boundary conditions

problem = set_boundary_conditions( ...
    problem, 'left', 'Neumann', ...
    @(y) -pi*cosh(pi*y));

problem = set_boundary_conditions( ...
    problem, 'right', 'Neumann', ...
    @(y) -pi*cosh(pi*y));

problem = set_boundary_conditions( ...
    problem, 'bottom', 'Neumann', ...
    @(x) 0*x);

problem = set_boundary_conditions( ...
    problem, 'top', 'Neumann', ...
    @(x) pi*sinh(pi)*sin(pi*x));

%% Create computational grid

grid = create_grid(problem);

grid = number_interior_nodes(problem, grid);

%% Assemble linear system

[A, b] = assemble_system(problem, grid);

%% Diagnose matrix row sums

row_sums = full(sum(A, 2));

[max_residual, kmax] = max(abs(row_sums));

[jmax, imax] = find(grid.K == kmax);

fprintf('\n===== MATRIX DIAGNOSTICS =====\n');

fprintf('Maximum row sum: %.8e\n', max_residual);

fprintf('Row index: %d\n', kmax);

fprintf('Interior node: i = %d, j = %d\n', imax, jmax);

fprintf('Row sum: %.8e\n', row_sums(kmax));

fprintf('==============================\n');

%% Check right nullspace

n = grid.n;

one_vector = ones(n,1);

right_null_residual = norm(A*one_vector, inf);

%% Check left nullspace

left_null = null(full(A'), 1e-10);

left_nullity = size(left_null,2);

if left_nullity == 1

    compatibility_residual = abs(left_null' * b) / ...
        (norm(left_null) * max(norm(b), eps));

else

    compatibility_residual = NaN;

end

% Normalize left nullspace vector
w = left_null / norm(left_null);

% Compatibility diagnostics
compatibility = w' * b;

fprintf('\n===== COMPATIBILITY DIAGNOSTICS =====\n');
fprintf('w'' * b: %.12e\n', compatibility);
fprintf('Norm of b: %.12e\n', norm(b));
fprintf('Norm of w: %.12e\n', norm(w));
fprintf('Left nullspace residual: %.12e\n', norm(A' * w));
fprintf('=====================================\n');

%% Display results

fprintf('\n===== NEUMANN ASSEMBLY TEST =====\n');

fprintf('Number of unknowns: %d\n', n);

fprintf('Right nullspace residual: %.8e\n', ...
    right_null_residual);

fprintf('Left nullspace dimension: %d\n', ...
    left_nullity);

fprintf('Compatibility residual: %.8e\n', ...
    compatibility_residual);

fprintf('================================\n');