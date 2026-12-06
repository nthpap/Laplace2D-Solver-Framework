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

function plot_solution_3d(ax, gridData, U)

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
    
    %% Create Three-Dimensional Surface Plot
    
    surf(ax, gridData.X, gridData.Y, U);
    
    %% Configure Plot Appearance
    
    xlabel(ax, 'x');
    ylabel(ax, 'y');
    zlabel(ax, 'u(x,y)');
    
    title(ax, '3D Numerical Solution');
    
    colorbar(ax);
    
    grid(ax, 'on');
    axis(ax, 'tight');
    view(ax, 45, 30);

end



% function fig = plot_solution_3d(grid, U)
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
%     %% Create three-dimensional surface plot
% 
%     fig = figure;
% 
%     surf(grid.X, grid.Y, U);
% 
%     %% Configure plot appearance
% 
%     xlabel('x');
%     ylabel('y');
%     zlabel('u(x,y)');
% 
%     title('Numerical Solution');
% 
%     colorbar;
% 
%     ax = gca;
%     ax.XGrid = 'on';
%     ax.YGrid = 'on';
%     ax.ZGrid = 'on';
% 
%     axis tight;
%     view(45, 30);
% 
% end