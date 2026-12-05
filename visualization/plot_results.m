%% ========================================================================
% FILE: plot_results.m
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


function figures = plot_results(grid, U, residual, performance, ...
    convergence_results, comparison)

    %% Validate input
    
    if nargin ~= 6
        error(['plot_results requires six inputs: grid, U, residual, ', ...
            'performance, convergence_results and comparison.']);
    end
    
    %% Plot numerical solution
    
    figures.solution_3d = plot_solution_3d(grid, U);
    
    figures.solution_2d = plot_solution_2d(grid, U);
    
    %% Plot numerical residuals
    
    figures.residual = plot_residual(residual);
    
    %% Plot computational performance
    
    figures.performance = plot_performance(performance);
    
    %% Plot grid convergence
    
    figures.grid_convergence = ...
        plot_grid_convergence(convergence_results);
    
    %% Plot solver comparison
    
    figures.solver_comparison = ...
        plot_solver_comparison(comparison);

end
