%% ========================================================================
% FILE: reconstruct_solution.m
% 
% DESCRIPTION:
%
% TEST FOR NOW...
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

    %% Initialize solution matrix

    U = zeros(problem.grid.N + 1, problem.grid.M + 1);

    %% Validate dimensions

    if numel(u) ~= grid.n
        error('Solution vector has an incompatible size.');
    end

    %% Insert interior solution values

    for j = 2:grid.ny-1

        for i = 2:grid.nx-1

            k = grid.K(j,i);

            U(j,i) = u(k);

        end

    end

    %% Reconstruct bottom boundary

    for i = 2:problem.grid.M

        x = grid.x(i);

        boundary = problem.boundary.bottom;
        g = boundary.func(x);

        if strcmpi(boundary.type, 'Dirichlet')

            U(1,i) = g;

        elseif strcmpi(boundary.type, 'Neumann')

            U(1,i) = (2*problem.grid.hy*g ...
                      + 4*U(2,i) - U(3,i)) / 3;

        end

    end

    %% Reconstruct top boundary

    for i = 2:problem.grid.M

        x = grid.x(i);

        boundary = problem.boundary.top;
        g = boundary.func(x);

        if strcmpi(boundary.type, 'Dirichlet')

            U(end,i) = g;

        elseif strcmpi(boundary.type, 'Neumann')

            U(end,i) = (2*problem.grid.hy*g ...
                        + 4*U(end-1,i) - U(end-2,i)) / 3;

        end

    end

    %% Reconstruct left boundary

    for j = 2:problem.grid.N

        y = grid.y(j);

        boundary = problem.boundary.left;
        g = boundary.func(y);

        if strcmpi(boundary.type, 'Dirichlet')

            U(j,1) = g;

        elseif strcmpi(boundary.type, 'Neumann')

            U(j,1) = (2*problem.grid.hx*g ...
                      + 4*U(j,2) - U(j,3)) / 3;

        end

    end

    %% Reconstruct right boundary

    for j = 2:problem.grid.N

        y = grid.y(j);

        boundary = problem.boundary.right;
        g = boundary.func(y);

        if strcmpi(boundary.type, 'Dirichlet')

            U(j,end) = g;

        elseif strcmpi(boundary.type, 'Neumann')

            U(j,end) = (2*problem.grid.hx*g ...
                        + 4*U(j,end-1) - U(j,end-2)) / 3;

        end

    end

    %% Reconstruct corner values

    % Bottom-left

    U(1,1) = reconstruct_corner( ...
        problem.boundary.bottom, grid.x(1), problem.grid.hy, ...
        U(2,1), U(3,1), ...
        problem.boundary.left, grid.y(1), problem.grid.hx, ...
        U(1,2), U(1,3));

    % Bottom-right

    U(1,end) = reconstruct_corner( ...
        problem.boundary.bottom, grid.x(end), problem.grid.hy, ...
        U(2,end), U(3,end), ...
        problem.boundary.right, grid.y(1), problem.grid.hx, ...
        U(1,end-1), U(1,end-2));

    % Top-left

    U(end,1) = reconstruct_corner( ...
        problem.boundary.top, grid.x(1), problem.grid.hy, ...
        U(end-1,1), U(end-2,1), ...
        problem.boundary.left, grid.y(end), problem.grid.hx, ...
        U(end,2), U(end,3));

    % Top-right

    U(end,end) = reconstruct_corner( ...
        problem.boundary.top, grid.x(end), problem.grid.hy, ...
        U(end-1,end), U(end-2,end), ...
        problem.boundary.right, grid.y(end), problem.grid.hx, ...
        U(end,end-1), U(end,end-2));

end


%% ========================================================================
% Local function: reconstruct_corner
%% ========================================================================

function ub = reconstruct_corner( ...
    boundary1, coordinate1, h1, u1, u2, ...
    boundary2, coordinate2, h2, v1, v2)

    %% Evaluate boundary functions

    g1 = boundary1.func(coordinate1);
    g2 = boundary2.func(coordinate2);

    type1 = lower(boundary1.type);
    type2 = lower(boundary2.type);

    %% Apply boundary conditions

    if strcmp(type1, 'dirichlet') && ...
       strcmp(type2, 'dirichlet')

        tolerance = 1e-10 * max([1, abs(g1), abs(g2)]);

        if abs(g1 - g2) > tolerance
            error('Incompatible Dirichlet conditions at corner.');
        end

        ub = g1;

    elseif strcmp(type1, 'dirichlet')

        ub = g1;

    elseif strcmp(type2, 'dirichlet')

        ub = g2;

    elseif strcmp(type1, 'neumann') && ...
           strcmp(type2, 'neumann')

        % First estimate from boundary 1

        ub1 = (2*h1*g1 + 4*u1 - u2) / 3;

        % Second estimate from boundary 2

        ub2 = (2*h2*g2 + 4*v1 - v2) / 3;

        % Average of the two second-order estimates

        ub = (ub1 + ub2) / 2;

    else

        error('Unsupported boundary condition type.');

    end

end


