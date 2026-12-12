%% ========================================================================
% FILE: plot_solution_2d.m
% 
% DESCRIPTION:
%
% Generates a two-dimensional contour plot of the numerical solution
% over the computational domain.
%
% The solution is visualized using filled contour levels, with a colorbar
% indicating the corresponding numerical values.
% 
% Inputs:
%   ax       - Axes handle where the contour plot is displayed.
%   gridData - Structure containing the computational grid coordinates:
%              X : Matrix of x-coordinates.
%              Y : Matrix of y-coordinates.
%   U        - Matrix containing the numerical solution over the grid.
%
% The function validates the supplied axes, grid coordinates, and
% solution dimensions before generating the contour visualization.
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

function plot_solution_2d(ax, gridData, U)

    %% Validate Input
    
    % Ensure that a valid axes handle is provided.
    if ~isgraphics(ax, 'axes')
        error('A valid axes handle must be provided.');
    end
    
    % Verify that the computational grid contains both coordinate matrices.
    if ~isfield(gridData, 'X') || ~isfield(gridData, 'Y')
        error('Grid must contain X and Y coordinates.');
    end
    
    % Ensure that the grid coordinates and solution matrix have
    % compatible dimensions.
    if ~isequal(size(gridData.X), size(gridData.Y), size(U))
        error('Grid coordinates and solution matrix must have equal dimensions.');
    end
    
    %% Clear Axes
    
    % Remove previously displayed graphics from the axes.
    cla(ax);
    
    %% Generate Two-Dimensional Contour Plot
    
    % Visualize the numerical solution using filled contour levels.
    contourf(ax, gridData.X, gridData.Y, U, 20);
    
    %% Configure Plot Appearance
    
    % Set the coordinate axis labels and plot title.
    xlabel(ax, 'x');
    ylabel(ax, 'y');
    
    title(ax, '2D Contour Plot');
    
    % Display a colorbar indicating the numerical solution values.
    colorbar(ax);
    
    % Enable grid lines and preserve the spatial proportions
    % of the computational domain.
    grid(ax, 'on');
    axis(ax, 'equal');
    axis(ax, 'tight');

end