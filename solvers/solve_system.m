%% ========================================================================
% FILE: solve_system.m
% 
% DESCRIPTION:
%
% TEST FOR NOW...
% 
% AUTHOR:     Nikolaos Theodoros Papadopoulos
% SUPERVISOR: Prof. Theodoros Zygiridis
%
% UNIVERSITY: University of Western Macedonia, 
% SCHOOL:     School of Engineering
% DEPARTMENT: Electrical and Computer Engineering
%
% DATE: November 2026
%
% COPYRIGHTS:
% Copyright (c) 2026, Nikolaos Theodoros Papadopoulos, Theodoros Zygiridis. All rights reserved.
% Unauthorized redistribution, reproduction, or use of this code 
% without the express written consent of the creator is strictly prohibited.
%
% CONTACT: nthpapadopoulos@gmail.com
%% ========================================================================


function [u, info] = solve_system(A, b, method, problem)

    info = struct();

    %% Identify boundary configuration

    if nargin >= 4

        info.boundary_type = get_boundary_type(problem);

    else

        info.boundary_type = 'Unknown';

    end

    %% Handle Pure Neumann boundary conditions

    if strcmpi(info.boundary_type, 'Neumann')

        n = length(b);

        % Compute the left nullspace of A.
        Z = null(full(A'));

        if size(Z, 2) ~= 1
            error('Pure Neumann system must have a one-dimensional left nullspace.');
        end

        z = Z(:, 1);

        % Check the compatibility condition.
        compatibility_residual = abs(z' * b);

        compatibility_tolerance = 1e-10 * norm(z) * norm(b);

        info.compatibility_residual = compatibility_residual;

        if compatibility_residual > compatibility_tolerance
            error('Pure Neumann system does not satisfy the compatibility condition.');
        end

        % Impose the zero-mean constraint.
        e = ones(n, 1);

        A = [A, sparse(e);
             sparse(e'), sparse(1, 1)];

        b = [b; 0];

        info.gauge_condition = 'Zero arithmetic mean';

    end

    %% Select and execute the requested solver

    switch lower(method)

        case 'backslash'

            u = solve_backslash(A, b);

        case 'gaussian'

            u = solve_gaussian(A, b);

        case 'lu'

            u = solve_lu(A, b);

        case 'jacobi'

            [u, info.iterations] = solve_jacobi(A, b);

        case 'gauss-seidel'

            [u, info.iterations] = solve_gauss_seidel(A, b);

        case 'sor'

            [u, info.iterations] = solve_sor(A, b);

        otherwise

            error('Unknown solution method: %s', method);

    end

    %% Extract the physical solution for Pure Neumann problems

    if strcmpi(info.boundary_type, 'Neumann')

        info.lagrange_multiplier = u(end);

        u = u(1:end-1);

        info.solution_mean = mean(u);

    end

end


% function [u, info] = solve_system(A, b, method, problem)
% 
%     info = struct();
% 
%     %% Identify boundary configuration
% 
%     if nargin >= 4
% 
%         info.boundary_type = get_boundary_type(problem);
% 
%     else
% 
%         info.boundary_type = 'Unknown';
% 
%     end
% 
%     %% Select and execute the requested solver
% 
%     switch lower(method)
% 
%         case 'backslash'
% 
%             u = solve_backslash(A, b);
% 
%         case 'gaussian'
% 
%             u = solve_gaussian(A, b);
% 
%         case 'lu'
% 
%             u = solve_lu(A, b);
% 
%         case 'jacobi'
% 
%             [u, info.iterations] = solve_jacobi(A, b);
% 
%         case 'gauss-seidel'
% 
%             [u, info.iterations] = solve_gauss_seidel(A, b);
% 
%         case 'sor'
% 
%             [u, info.iterations] = solve_sor(A, b);
% 
%         otherwise
% 
%             error('Unknown solution method: %s', method);
% 
%     end
% 
% end