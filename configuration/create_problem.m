%% ========================================================================
% FILE: create_problem.m
% 
% DESCRIPTION:
%
% Initializes the structure defining a 2D Laplace problem.
% 
% Inputs:
%   Lx - Domain length along the x-axis.
%   Ly - Domain length along the y-axis.
%   M  - Number of grid intervals along the x-axis.
%   N  - Number of grid intervals along the y-axis.
%
% Output:
%   problem - Structure containing the domain dimensions, grid
%             parameters, and boundary condition definitions.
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

function problem = create_problem(Lx, Ly, M, N)

    %% Domain Definition
    
    % Define the rectangular computational domain.
    problem.domain.xmin = 0;
    problem.domain.xmax = Lx;
    
    problem.domain.ymin = 0;
    problem.domain.ymax = Ly;
    
    %% Grid Configuration
    
    % Store the grid resolution and calculate the spatial step sizes.
    problem.grid.M = M;
    problem.grid.N = N;
    
    problem.grid.hx = Lx / M;
    problem.grid.hy = Ly / N;
    
    %% Boundary Condition Initialization
    
    % Initialize all four boundary sides with empty conditions.
    % The actual boundary types and functions are assigned separately.
    sides = {'left', 'right', 'bottom', 'top'};
    
        for k = 1:length(sides)
        
            side = sides{k};
        
            problem.boundary.(side).type = '';
            problem.boundary.(side).func = [];
        
        end
    
end