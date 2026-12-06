%% ========================================================================
% FILE: plot_solution_2d.m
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

function plot_solution_2d(ax, gridData, U)

    %% Validate Input
    
    if ~isgraphics(ax, 'axes')
        error('A valid axes handle must be provided.');
    end
    
    if ~isfield(gridData, 'X') || ~isfield(gridData, 'Y')
        error('Grid must contain X and Y coordinates.');
    end
    
    if ~isequal(size(gridData.X), size(gridData.Y), size(U))
        error('Grid coordinates and solution matrix must have equal dimensions.');
    end
    
    %% Clear Axes
    
    cla(ax);
    
    %% Create Two-Dimensional Contour Plot
    
    contourf(ax, gridData.X, gridData.Y, U, 20);
    
    %% Configure Plot Appearance
    
    xlabel(ax, 'x');
    ylabel(ax, 'y');
    
    title(ax, '2D Contour Plot');
    
    colorbar(ax);
    
    grid(ax, 'on');
    axis(ax, 'equal');
    axis(ax, 'tight');

end



% function fig = plot_solution_2d(grid, U)
% 
%     %% Validate input
% 
%     if ~isfield(grid, 'X') || ~isfield(grid, 'Y')
%         error('Grid must contain X and Y coordinates.');
%     end
% 
%     if ~isequal(size(grid.X), size(grid.Y), size(U))
%         error('Grid coordinates and solution matrix must have equal dimensions.');
%     end
% 
%     %% Create two-dimensional contour plot
% 
%     fig = figure;
% 
%     contourf(grid.X, grid.Y, U, 20);
% 
%     %% Configure plot appearance
% 
%     xlabel('x');
%     ylabel('y');
% 
%     title('Numerical Solution - Contour Plot');
% 
%     colorbar;
% 
%     axis equal;
%     axis tight;
% 
%     ax = gca;
%     ax.XGrid = 'on';
%     ax.YGrid = 'on';
% 
% end