%% ========================================================================
% FILE: create_grid.m
% 
% DESCRIPTION:
%
% Generates the computational grid for a 2D Laplace problem.
%
% Input:
%   problem - Structure containing the domain dimensions and grid resolution.
%
% Output:
%   grid    - Structure containing:
%             x, y : Grid coordinates along the x- and y-axes.
%             X, Y : 2D coordinate matrices.
%             nx   : Number of grid nodes along the x-axis.
%             ny   : Number of grid nodes along the y-axis.
%             n    : Total number of interior nodes.
%             K    : Matrix mapping interior nodes to their global indices.
%
% Interior nodes are numbered row by row, from left to right and
% from bottom to top, excluding the boundary nodes.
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

function grid = create_grid(problem)

    %% Extract Domain and Grid Parameters
    
    % Retrieve the computational domain limits.
    xmin = problem.domain.xmin;
    xmax = problem.domain.xmax;
    
    ymin = problem.domain.ymin;
    ymax = problem.domain.ymax;
    
    % Retrieve the number of grid intervals along each axis.
    M = problem.grid.M;
    N = problem.grid.N;
    
    %% Generate Grid Coordinates
    
    % Divide each domain axis into equally spaced grid intervals.
    grid.x = linspace(xmin, xmax, M+1);
    grid.y = linspace(ymin, ymax, N+1);
    
    %% Generate 2D Computational Grid
    
    % Construct coordinate matrices for the entire computational domain.
    [grid.X, grid.Y] = meshgrid(grid.x, grid.y);
    
    %% Determine Grid Dimensions
    
    % Calculate the total number of grid nodes along each axis,
    % including the boundary nodes
    grid.nx = M + 1;
    grid.ny = N + 1;
    
    %% Calculate Number of Interior Nodes
    
    % Exclude the two boundary layers along each axis.
    grid.n = (grid.nx - 2) * (grid.ny - 2);
    
    %% Assign Interior Node Indices
    
    % Initialize the indexing matrix. Boundary nodes retain a zero value,
    % while interior nodes receive consecutive positive integer indices.
    grid.K = zeros(grid.ny, grid.nx);
    
    k = 0;
    
    % Number the interior nodes row by row, from left to right.
    for j = 2:grid.ny-1
        for i = 2:grid.nx-1
    
            k = k + 1;
            grid.K(j,i) = k;
    
        end
    end

end