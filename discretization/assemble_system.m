%% ========================================================================
% FILE: assemble_system.m
% 
% DESCRIPTION:
%
% Constructs the linear system arising from the
% finite-difference discretization of the 2D Laplace equation.
%
% Inputs:
%   problem - Structure containing the domain parameters, grid spacing,
%             and boundary condition definitions.
%   grid    - Structure containing the grid coordinates, dimensions,
%             and interior node indexing.
%
% Outputs:
%   A - Sparse coefficient matrix of the discretized linear system.
%   b - Right-hand-side vector of the discretized linear system.
%
% The function applies the five-point finite-difference stencil to
% interior nodes and incorporates the prescribed boundary conditions.
% Dirichlet conditions contribute to the right-hand side, while Neumann
% conditions are incorporated using a second-order one-sided approximation.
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

function [A, b] = assemble_system(problem, grid)

    %% Extract Grid Parameters

    % Retrieve the spatial step sizes.
    hx = problem.grid.hx;
    hy = problem.grid.hy;

    % Retrieve the dimensions of the interior grid
    nx = grid.nx;
    ny = grid.ny;

    % Retrieve the total number of unknowns.
    n  = grid.n;

    %% Validate Grid Dimensions

    % Ensure that the interior grid contains enough nodes to support
    % the second-order one-sided approximation used for Neumann conditions.
    if nx < 3 || ny < 3
        error('At least three interior nodes are required in each direction.');
    end

    %% Validate Boundary Conditions

    % Check that all four domain boundaries have valid definitions.
    sides = {'left', 'right', 'bottom', 'top'};
    valid_types = {'Dirichlet', 'Neumann'};

    for s = 1:numel(sides)  % Before: length not numel

        side = sides{s};
        boundary = problem.boundary.(side);

        % Ensure that a boundary condition has been assigned.
        if isempty(boundary.type)
            error('Boundary condition for side "%s" is not defined.', side);
        end

        % Ensure that the boundary condition type is supported.
        if ~any(strcmpi(boundary.type, valid_types))
            error('Invalid boundary condition type for side "%s".', side);
        end

        % Ensure that the boundary condition is defined by a function handle.
        if ~isa(boundary.func, 'function_handle')
            error('Invalid boundary function for side "%s".', side);
        end

    end

    %% Initialize Linear System

    % Initialize the sparse coefficient matrix and right-hand-side vector.
    A = sparse(n, n);
    b = zeros(n, 1);

    %% Calculate Finite-Difference Coefficients

    % Coefficients associated with the second-order spatial derivatives.
    cx = 1 / hx^2;
    cy = 1 / hy^2;

    % Central coefficient of the five-point finite-difference stencil.
    c0 = 2*cx + 2*cy;

   %% Assemble Coefficient Matrix and Right-Hand-Side Vector

   % Iterate over all interior nodes of the computational grid.
    for j = 1:ny

        for i = 1:nx

            % Retrieve the global index of the current interior node.
            k = grid.K(j,i);

            % Assign the central coefficient of the five-point stencil.
            A(k,k) = c0;

            %% Left Boundary Contribution

            if i > 1

                % The left neighbor is an interior node.
                A(k,grid.K(j,i-1)) = ...
                    A(k,grid.K(j,i-1)) - cx;

            else

                % The current node is adjacent to the left boundary.
                % Evaluate the boundary condition at the corresponding y-coordinate.
                y = grid.y(j+1);

                if strcmpi(problem.boundary.left.type, 'Dirichlet')

                    % Dirichlet condition: add the prescribed value to the RHS.
                    g = problem.boundary.left.func(y);
                    b(k) = b(k) + cx*g;

                else

                    % Neumann condition: incorporate the second-order
                    % one-sided approximation into the matrix and RHS.
                    [a1, a2, rhs] = assemble_boundary_contribution( ...
                        problem.boundary.left, y, hx, cx);

                    A(k,k) = A(k,k) + a1;

                    A(k,grid.K(j,i+1)) = ...
                        A(k,grid.K(j,i+1)) + a2;

                    b(k) = b(k) + rhs;

                end

            end

            %% Right Boundary Contribution

            if i < nx

                % The right neighbor is an interior node.
                A(k,grid.K(j,i+1)) = ...
                    A(k,grid.K(j,i+1)) - cx;

            else

                % The current node is adjacent to the right boundary.
                % Evaluate the boundary condition at the corresponding y-coordinate.
                y = grid.y(j+1);

                if strcmpi(problem.boundary.right.type, 'Dirichlet')

                    % Dirichlet condition: add the prescribed value to the RHS.
                    g = problem.boundary.right.func(y);
                    b(k) = b(k) + cx*g;

                else

                    % Neumann condition: incorporate the second-order
                    % one-sided approximation into the matrix and RHS.
                    [a1, a2, rhs] = assemble_boundary_contribution( ...
                        problem.boundary.right, y, hx, cx);

                    A(k,k) = A(k,k) + a1;

                    A(k,grid.K(j,i-1)) = ...
                        A(k,grid.K(j,i-1)) + a2;

                    b(k) = b(k) + rhs;

                end

            end

            %% Bottom Boundary Contribution

            if j > 1

                % The bottom neighbor is an interior node.
                A(k,grid.K(j-1,i)) = ...
                    A(k,grid.K(j-1,i)) - cy;

            else

                % The current node is adjacent to the bottom boundary.
                % Evaluate the boundary condition at the corresponding x-coordinate.
                x = grid.x(i+1);

                if strcmpi(problem.boundary.bottom.type, 'Dirichlet')

                    % Dirichlet condition: add the prescribed value to the RHS.
                    g = problem.boundary.bottom.func(x);
                    b(k) = b(k) + cy*g;

                else

                    % Neumann condition: incorporate the second-order
                    % one-sided approximation into the matrix and RHS.
                    [a1, a2, rhs] = assemble_boundary_contribution( ...
                        problem.boundary.bottom, x, hy, cy);

                    A(k,k) = A(k,k) + a1;

                    A(k,grid.K(j+1,i)) = ...
                        A(k,grid.K(j+1,i)) + a2;

                    b(k) = b(k) + rhs;

                end

            end

            %% Top Boundary Contribution

            if j < ny

                % The top neighbor is an interior node.
                A(k,grid.K(j+1,i)) = ...
                    A(k,grid.K(j+1,i)) - cy;

            else

                % The current node is adjacent to the top boundary.
                % Evaluate the boundary condition at the corresponding x-coordinate.
                x = grid.x(i+1);

                if strcmpi(problem.boundary.top.type, 'Dirichlet')

                    % Dirichlet condition: add the prescribed value to the RHS.
                    g = problem.boundary.top.func(x);
                    b(k) = b(k) + cy*g;

                else

                    % Neumann condition: incorporate the second-order
                    % one-sided approximation into the matrix and RHS.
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

