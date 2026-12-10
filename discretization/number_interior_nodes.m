%% ========================================================================
% FILE: number_interior_nodes.m
% 
% DESCRIPTION:
%
% Assigns indices to the interior grid nodes.
%
% Inputs:
%   problem - Structure containing the grid resolution.
%   grid    - Existing grid structure to be updated.
%
% Output:
%   grid    - Updated grid structure containing:
%             nx : Number of interior nodes along the x-axis.
%             ny : Number of interior nodes along the y-axis.
%             n  : Total number of interior nodes (unknowns).
%             K  : Matrix mapping interior nodes to their global indices.
%
% Interior nodes are numbered consecutively, row by row,
% from left to right and from bottom to top.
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

function grid = number_interior_nodes(problem, grid)
    
    %% Determine Number of Interior Nodes
    
    % Exclude the two boundary nodes along each axis.
    nx = problem.grid.M - 1;
    ny = problem.grid.N - 1;
    
    %% Store Interior Grid Dimensions
    
    % Store the number of interior nodes along each axis.
    grid.nx = nx;
    grid.ny = ny;
    
    % Calculate the total number of unknowns.
    grid.n = nx * ny;
    
    %% Assign Interior Node Indices
    
    % Initialize the indexing matrix.
    grid.K = zeros(ny, nx);
    
    % Assign consecutive indices to the interior nodes.
    for j = 1:ny
        for i = 1:nx
    
            k = (j-1)*nx + i;
    
            grid.K(j,i) = k;
    
        end
    end

end