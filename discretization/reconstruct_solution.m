%% ========================================================================
% FILE: reconstruct_solution.m
% 
% DESCRIPTION:
%
% Reconstructs the full solution matrix from the computed interior 
% solution vector.
%
% Inputs:
%   problem - Structure containing the domain parameters and boundary
%             condition definitions.
%   grid    - Structure containing the grid coordinates, dimensions,
%             and interior node indexing.
%   u       - Vector containing the computed values at the interior nodes.
%
% Output:
%   U       - Matrix containing the solution at all grid nodes,
%             including interior, boundary, and corner nodes.
%
% Boundary values are reconstructed using the prescribed Dirichlet
% conditions or second-order one-sided finite-difference approximations
% for Neumann conditions.
%
% Corner values are determined by combining the boundary conditions
% imposed on the two adjacent sides.
% 
% AUTHOR:     Nikolaos Theodoros Papadopoulos
% SUPERVISOR: Prof. Theodoros Zygiridis
%
% UNIVERSITY: University of Western Macedonia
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


function U = reconstruct_solution(problem, grid, u)

    %% Initialize Solution Matrix

    % Initialize the full solution matrix, including all boundary nodes.
    U = zeros(problem.grid.N + 1, problem.grid.M + 1);

    %% Validate Solution Vector Dimensions

    % Ensure that the solution vector contains one value for each
    % interior node of the computational grid.
    if numel(u) ~= grid.n
        error('Solution vector has an incompatible size.');
    end

    %% Insert Interior Solution Values

    % Map the computed interior solution values to their corresponding
    % positions in the full solution matrix.
    for j = 1:grid.ny

        for i = 1:grid.nx

            k = grid.K(j,i);

            U(j+1,i+1) = u(k);

        end

    end

     %% Reconstruct Bottom Boundary

    % Evaluate the prescribed boundary condition at each interior
    % grid point along the bottom boundary.
    for i = 2:problem.grid.M

        x = grid.x(i);

        boundary = problem.boundary.bottom;
        g = boundary.func(x);

        if strcmpi(boundary.type, 'Dirichlet')

            % Assign the prescribed Dirichlet boundary value.
            U(1,i) = g;

        elseif strcmpi(boundary.type, 'Neumann')

            % Reconstruct the boundary value using a second-order
            % one-sided finite-difference approximation.
            U(1,i) = (2*problem.grid.hy*g ...
                      + 4*U(2,i) - U(3,i)) / 3;

        end

    end

    %% Reconstruct Top Boundary

    % Evaluate the prescribed boundary condition at each interior
    % grid point along the top boundary.
    for i = 2:problem.grid.M

        x = grid.x(i);

        boundary = problem.boundary.top;
        g = boundary.func(x);

        if strcmpi(boundary.type, 'Dirichlet')

            % Assign the prescribed Dirichlet boundary value.
            U(end,i) = g;

        elseif strcmpi(boundary.type, 'Neumann')

            % Reconstruct the boundary value using a second-order
            % one-sided finite-difference approximation.
            U(end,i) = (2*problem.grid.hy*g ...
                        + 4*U(end-1,i) - U(end-2,i)) / 3;

        end

    end

    %% Reconstruct Left Boundary

    % Evaluate the prescribed boundary condition at each interior
    % grid point along the left boundary.
    for j = 2:problem.grid.N

        y = grid.y(j);

        boundary = problem.boundary.left;
        g = boundary.func(y);

        if strcmpi(boundary.type, 'Dirichlet')

            % Assign the prescribed Dirichlet boundary value.
            U(j,1) = g;

        elseif strcmpi(boundary.type, 'Neumann')

            % Reconstruct the boundary value using a second-order
            % one-sided finite-difference approximation.
            U(j,1) = (2*problem.grid.hx*g ...
                      + 4*U(j,2) - U(j,3)) / 3;

        end

    end

    %% Reconstruct Right Boundary

    % Evaluate the prescribed boundary condition at each interior
    % grid point along the right boundary.
    for j = 2:problem.grid.N

        y = grid.y(j);

        boundary = problem.boundary.right;
        g = boundary.func(y);

        if strcmpi(boundary.type, 'Dirichlet')

            % Assign the prescribed Dirichlet boundary value.
            U(j,end) = g;

        elseif strcmpi(boundary.type, 'Neumann')

            % Reconstruct the boundary value using a second-order
            % one-sided finite-difference approximation.
            U(j,end) = (2*problem.grid.hx*g ...
                        + 4*U(j,end-1) - U(j,end-2)) / 3;

        end

    end

    %% Reconstruct Corner Values

    % Each corner is shared by two adjacent boundaries.
    % The local function reconstruct_corner combines their conditions.

    % Bottom-left corner.
    U(1,1) = reconstruct_corner( ...
        problem.boundary.bottom, grid.x(1), problem.grid.hy, ...
        U(2,1), U(3,1), ...
        problem.boundary.left, grid.y(1), problem.grid.hx, ...
        U(1,2), U(1,3));

    % Bottom-right corner.
    U(1,end) = reconstruct_corner( ...
        problem.boundary.bottom, grid.x(end), problem.grid.hy, ...
        U(2,end), U(3,end), ...
        problem.boundary.right, grid.y(1), problem.grid.hx, ...
        U(1,end-1), U(1,end-2));

    % Top-left corner.
    U(end,1) = reconstruct_corner( ...
        problem.boundary.top, grid.x(1), problem.grid.hy, ...
        U(end-1,1), U(end-2,1), ...
        problem.boundary.left, grid.y(end), problem.grid.hx, ...
        U(end,2), U(end,3));

    % Top-right corner.
    U(end,end) = reconstruct_corner( ...
        problem.boundary.top, grid.x(end), problem.grid.hy, ...
        U(end-1,end), U(end-2,end), ...
        problem.boundary.right, grid.y(end), problem.grid.hx, ...
        U(end,end-1), U(end,end-2));

end


%% Local Function: Corner Reconstruction

% DESCRIPTION:
% Determines the solution value at a domain corner.
%
% Inputs:
%   boundary1, boundary2 - Boundary condition structures for the two
%                          sides meeting at the corner.
%   coordinate1, coordinate2 - Coordinates at which the boundary
%                              functions are evaluated.
%   h1, h2 - Grid spacings normal to the corresponding boundaries.
%   u1, u2 - First and second adjacent solution values along boundary 1.
%   v1, v2 - First and second adjacent solution values along boundary 2.
%
% Output:
%   ub - Reconstructed solution value at the corner.
%
% When both conditions are Dirichlet, their prescribed values must
% agree within a numerical tolerance.
% When only one condition is Dirichlet, its value determines the corner.
% When both conditions are Neumann, the two independent estimates
% are averaged.

function ub = reconstruct_corner( ...
    boundary1, coordinate1, h1, u1, u2, ...
    boundary2, coordinate2, h2, v1, v2)

    %% Evaluate Boundary Functions

    % Evaluate both boundary conditions at the corner coordinates.
    g1 = boundary1.func(coordinate1);
    g2 = boundary2.func(coordinate2);

    % Normalize boundary type names for case-insensitive comparison.
    type1 = lower(boundary1.type);
    type2 = lower(boundary2.type);

    %% Apply Boundary Conditions

    if strcmp(type1, 'dirichlet') && ...
       strcmp(type2, 'dirichlet')

        % Both boundaries prescribe the corner value.
        % Check their compatibility within a relative numerical tolerance.
        tolerance = 1e-10 * max([1, abs(g1), abs(g2)]);

        if abs(g1 - g2) > tolerance
            error('Incompatible Dirichlet conditions at corner.');
        end

        % Use the prescribed Dirichlet value.
        ub = g1;

    elseif strcmp(type1, 'dirichlet')

        % The first boundary prescribes the corner value.
        ub = g1;

    elseif strcmp(type2, 'dirichlet')

        % The second boundary prescribes the corner value.
        ub = g2;

    elseif strcmp(type1, 'neumann') && ...
           strcmp(type2, 'neumann')

        % Both boundaries provide independent estimates of the corner value.
        % Reconstruct each estimate using a second-order one-sided
        % finite-difference approximation.
        ub1 = (2*h1*g1 + 4*u1 - u2) / 3;
        ub2 = (2*h2*g2 + 4*v1 - v2) / 3;

        % Combine the two estimates by taking their arithmetic mean.
        ub = (ub1 + ub2) / 2;

    else

        % Reject unsupported combinations of boundary conditions.
        error('Unsupported boundary condition type.');

    end

end