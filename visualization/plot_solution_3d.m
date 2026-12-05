%% ========================================================================
% FILE: plot_solution_3d.m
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

function fig = plot_solution_3d(grid, U)

    %% Validate input
    
    if ~isfield(grid, 'X') || ~isfield(grid, 'Y')
        error('Grid must contain X and Y coordinates.');
    end
    
    if ~isequal(size(grid.X), size(grid.Y), size(U))
        error('Grid coordinates and solution matrix must have equal dimensions.');
    end
    
    %% Create three-dimensional surface plot
    
    fig = figure;
    
    surf(grid.X, grid.Y, U);
    
    %% Configure plot appearance
    
    xlabel('x');
    ylabel('y');
    zlabel('u(x,y)');
    
    title('Numerical Solution');
    
    colorbar;
    
    ax = gca;
    ax.XGrid = 'on';
    ax.YGrid = 'on';
    ax.ZGrid = 'on';
    
    axis tight;
    view(45, 30);

end