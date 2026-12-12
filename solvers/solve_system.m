%% ========================================================================
% FILE: solve_system.m
% 
% DESCRIPTION:
%
% Selects and executes a numerical solver for a linear system.
%
% Inputs:
%   A       - Coefficient matrix of the linear system.
%   b       - Right-hand-side vector.
%   method  - Name of the numerical solution method:
%             'backslash', 'gaussian', 'lu', 'jacobi',
%             'gauss-seidel', or 'sor'.
%   problem - Problem structure containing the boundary condition
%             definitions (optional).
%
% Outputs:
%   u    - Computed solution vector.
%   info - Structure containing additional information about the
%          solution process, including convergence status,
%          boundary configuration, and compatibility information.
%
% For pure Neumann problems, the coefficient matrix is singular
% because the solution is determined only up to an additive constant.
% The compatibility condition is checked and a zero-mean constraint
% is imposed through an augmented system with a Lagrange multiplier.
% 
% AUTHOR:     Nikolaos Theodoros Papadopoulos
% SUPERVISOR: Prof. Theodoros Zygiridis
%
% UNIVERSITY: University of Western Macedonia, 
% SCHOOL:     School of Engineering
% DEPARTMENT: Electrical and Computer Engineering
%
% DATE: December 2026
%
% COPYRIGHTS:
% Copyright (c) 2026, Nikolaos Theodoros Papadopoulos, Theodoros Zygiridis. All rights reserved.
% Unauthorized redistribution, reproduction, or use of this code 
% without the express written consent of the creator is strictly prohibited.
%
% CONTACT: nthpapadopoulos@gmail.com
%% ========================================================================

function [u, info] = solve_system(A, b, method, problem)

  %% Initialize Solver Information

    % Initialize the information structure and assume convergence
    % unless an iterative solver reports otherwise.
    info = struct();

    info.converged = true;

    %% Identify Boundary Configuration

    % Determine the overall boundary condition type when the
    % problem structure is provided.
    if nargin >= 4

        info.boundary_type = get_boundary_type(problem);

    else

        % Use an unspecified boundary configuration when no problem
        % structure is available.
        info.boundary_type = 'Unknown';

    end

    %% Handle Pure Neumann Boundary Conditions

    if strcmpi(info.boundary_type, 'Neumann')

        % Determine the number of unknowns in the original system.
        n = length(b);

        % Compute the left nullspace of A.
        % For a pure Neumann problem, its dimension is expected to be one.
        Z = null(full(A'));

        if size(Z, 2) ~= 1
            error('Pure Neumann system must have a one-dimensional left nullspace.');
        end

        % Extract a basis vector of the left nullspace.
        z = Z(:, 1);

        %% Compatibility Condition

        % Verify that the right-hand side is orthogonal to the
        % left nullspace of A.
        compatibility_residual = abs(z' * b);

        % Define a scale-dependent tolerance for the compatibility check.
        compatibility_tolerance = 1e-10 * norm(z) * norm(b);

        % Store the compatibility residual for subsequent analysis.
        info.compatibility_residual = compatibility_residual;

        if compatibility_residual > compatibility_tolerance
            error('Pure Neumann system does not satisfy the compatibility condition.');
        end

        %% Zero-Mean Constraint

        % Impose the zero arithmetic mean constraint:
        % sum(u) = 0.
        %
        % Introduce an additional unknown (Lagrange multiplier)
        % to obtain an augmented system.
        e = ones(n, 1);

        A = [A, sparse(e);
             sparse(e'), sparse(1, 1)];

        b = [b; 0];

        % Record the constraint imposed on the solution.
        info.gauge_condition = 'Zero arithmetic mean';

    end

    %% Select and Execute the Requested Solver

    % Dispatch the system to the solver specified by the user.
    switch lower(method)

        case 'backslash'

            u = solve_backslash(A, b);

        case 'gaussian'

            u = solve_gaussian(A, b);

        case 'lu'

            u = solve_lu(A, b);

        case 'jacobi'

            [u, info.iterations, info.converged] = ...
                solve_jacobi(A, b);

        case 'gauss-seidel'

            [u, info.iterations, info.converged] = ...
                solve_gauss_seidel(A, b);

        case 'sor'

            [u, info.iterations, info.converged] = ...
                solve_sor(A, b);

        otherwise

            % Reject unsupported solver names.
            error('Unknown solution method: %s', method);

    end

    %% Extract Physical Solution for Pure Neumann Problems

    if strcmpi(info.boundary_type, 'Neumann')

        % Store the Lagrange multiplier introduced by the constraint.
        info.lagrange_multiplier = u(end);

        % Remove the additional unknown and retain the physical solution.
        u = u(1:end-1);

        % Calculate and store the arithmetic mean of the solution.
        info.solution_mean = mean(u);

    end

end