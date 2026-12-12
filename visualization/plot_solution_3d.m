%% ========================================================================
% FILE: plot_solution_3d.m
% 
% DESCRIPTION:
%
% Generates a three-dimensional surface plot of the numerical solution
% over the computational domain.
%
% The solution is represented as a surface, where the x- and y-axes
% correspond to the spatial coordinates and the z-axis represents
% the computed solution values.
% 
% Inputs:
%   ax       - Axes handle where the surface plot is displayed.
%   gridData - Structure containing the computational grid coordinates:
%              X : Matrix of x-coordinates.
%              Y : Matrix of y-coordinates.
%   U        - Matrix containing the numerical solution over the grid.
%
% The function validates the supplied axes, grid coordinates, and
% solution dimensions before generating the surface visualization.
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

function plot_solution_3d(ax, gridData, U)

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
    
    %% Generate Three-Dimensional Surface Plot
    
    % Represent the numerical solution as a surface over the domain.
    surf(ax, gridData.X, gridData.Y, U);
    
    %% Configure Plot Appearance
    
    % Set the spatial coordinate labels and the solution axis label.
    xlabel(ax, 'x');
    ylabel(ax, 'y');
    zlabel(ax, 'u(x,y)');
    
    title(ax, '3D Numerical Solution');
    
    % Display a colorbar indicating the numerical solution values.
    colorbar(ax);
    
    % Enable grid lines and adjust the axes to fit the plotted surface.
    grid(ax, 'on');
    axis(ax, 'tight');
    
    % Set the viewing angle for the three-dimensional surface.
    view(ax, 45, 30);

end