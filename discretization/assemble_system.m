%% ========================================================================
% FILE: assemble_system.m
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

function [A, b] = assemble_system(problem, grid)

    %% Extract grid parameters

    hx = problem.grid.hx;
    hy = problem.grid.hy;

    nx = grid.nx;
    ny = grid.ny;
    n  = grid.n;

    %% Check grid size

    if nx < 3 || ny < 3
        error('At least three interior nodes are required in each direction.');
    end

    %% Check boundary conditions

    sides = {'left', 'right', 'bottom', 'top'};
    valid_types = {'Dirichlet', 'Neumann'};

    for s = 1:length(sides)

        side = sides{s};
        boundary = problem.boundary.(side);

        if isempty(boundary.type)
            error('Boundary condition for side "%s" is not defined.', side);
        end

        if ~any(strcmpi(boundary.type, valid_types))
            error('Invalid boundary condition type for side "%s".', side);
        end

        if ~isa(boundary.func, 'function_handle')
            error('Invalid boundary function for side "%s".', side);
        end

    end

    %% Initialize linear system

    A = sparse(n, n);
    b = zeros(n, 1);

    %% Finite difference coefficients

    cx = 1 / hx^2;
    cy = 1 / hy^2;

    c0 = 2*cx + 2*cy;

    %% Assemble matrix A and vector b

    for j = 1:ny

        for i = 1:nx

            % Global index of the interior node

            k = grid.K(j,i);

            % Central coefficient

            A(k,k) = c0;

            %% Left neighbor

            if i > 1

                A(k,grid.K(j,i-1)) = ...
                    A(k,grid.K(j,i-1)) - cx;

            else

                y = grid.y(j+1);

                if strcmpi(problem.boundary.left.type, 'Dirichlet')

                    g = problem.boundary.left.func(y);
                    b(k) = b(k) + cx*g;

                else

                    [a1, a2, rhs] = assemble_boundary_contribution( ...
                        problem.boundary.left, y, hx, cx);

                    A(k,k) = A(k,k) + a1;

                    A(k,grid.K(j,i+1)) = ...
                        A(k,grid.K(j,i+1)) + a2;

                    b(k) = b(k) + rhs;

                end

            end

            %% Right neighbor

            if i < nx

                A(k,grid.K(j,i+1)) = ...
                    A(k,grid.K(j,i+1)) - cx;

            else

                y = grid.y(j+1);

                if strcmpi(problem.boundary.right.type, 'Dirichlet')

                    g = problem.boundary.right.func(y);
                    b(k) = b(k) + cx*g;

                else

                    [a1, a2, rhs] = assemble_boundary_contribution( ...
                        problem.boundary.right, y, hx, cx);

                    A(k,k) = A(k,k) + a1;

                    A(k,grid.K(j,i-1)) = ...
                        A(k,grid.K(j,i-1)) + a2;

                    b(k) = b(k) + rhs;

                end

            end

            %% Bottom neighbor

            if j > 1

                A(k,grid.K(j-1,i)) = ...
                    A(k,grid.K(j-1,i)) - cy;

            else

                x = grid.x(i+1);

                if strcmpi(problem.boundary.bottom.type, 'Dirichlet')

                    g = problem.boundary.bottom.func(x);
                    b(k) = b(k) + cy*g;

                else

                    [a1, a2, rhs] = assemble_boundary_contribution( ...
                        problem.boundary.bottom, x, hy, cy);

                    A(k,k) = A(k,k) + a1;

                    A(k,grid.K(j+1,i)) = ...
                        A(k,grid.K(j+1,i)) + a2;

                    b(k) = b(k) + rhs;

                end

            end

            %% Top neighbor

            if j < ny

                A(k,grid.K(j+1,i)) = ...
                    A(k,grid.K(j+1,i)) - cy;

            else

                x = grid.x(i+1);

                if strcmpi(problem.boundary.top.type, 'Dirichlet')

                    g = problem.boundary.top.func(x);
                    b(k) = b(k) + cy*g;

                else

                    [a1, a2, rhs] = assemble_boundary_contribution( ...
                        problem.boundary.top, x, hy, cy);

                    A(k,k) = A(k,k) + a1;

                    A(k,grid.K(j-1,i)) = ...
                        A(k,grid.K(j-1,i)) + a2;

                    b(k) = b(k) + rhs;

                end

            end

        end

    end

end

