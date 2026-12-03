%% ========================================================================
% FILE: grid_convergence_study.m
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

function results = grid_convergence_study(problem, method)

    %% Define grid configurations
    
    N_values = [10 20 40 80 160];
    
    number_of_grids = length(N_values);
    
    %% Initialize results
    
    results = struct();
    
    results.method = method;
    results.grid_sizes = N_values;
    results.h_values = zeros(1, number_of_grids);
    
    results.solutions = cell(1, number_of_grids);
    results.solver_info = cell(1, number_of_grids);
    
    %% Solve the problem on every grid
    
    for q = 1:number_of_grids
    
        %% Update grid parameters
    
        problem_q = problem;
    
        problem_q.grid.M = N_values(q);
        problem_q.grid.N = N_values(q);
    
        Lx = problem.domain.xmax - problem.domain.xmin;
        Ly = problem.domain.ymax - problem.domain.ymin;
    
        problem_q.grid.hx = Lx / N_values(q);
        problem_q.grid.hy = Ly / N_values(q);
    
        %% Create computational grid
    
        grid_q = create_grid(problem_q);
    
        %% Number interior nodes
    
        grid_q = number_interior_nodes(problem_q, grid_q);
    
        %% Assemble linear system
    
        [A_q, b_q] = assemble_system(problem_q, grid_q);
    
        %% Solve linear system
    
        fprintf('Solving grid N = %d\n', N_values(q));
    
        [u_q, info_q] = solve_system(A_q, b_q, method);
    
        %% Reconstruct numerical solution
    
        U_q = reconstruct_solution(problem_q, grid_q, u_q);
    
        %% Store results
    
        results.solutions{q} = U_q;
        results.solver_info{q} = info_q;
    
        results.h_values(q) = max( ...
            problem_q.grid.hx, problem_q.grid.hy);
    
    end
    
    %% Compare consecutive grid solutions
    
    number_of_comparisons = number_of_grids - 1;

    results.comparisons.grid_coarse = N_values(1:end-1);
    results.comparisons.grid_fine = N_values(2:end);

    results.comparisons.h = results.h_values(2:end);
    
    results.differences.absolute = zeros(1, number_of_comparisons);
    results.differences.relative = zeros(1, number_of_comparisons);
    results.differences.maximum = zeros(1, number_of_comparisons);
    
    for q = 1:number_of_comparisons
    
        %% Extract consecutive numerical solutions
    
        U_coarse = results.solutions{q};
        U_fine = results.solutions{q+1};
    
        %% Restrict fine-grid solution to coarse-grid nodes
    
        U_fine_common = U_fine(1:2:end, 1:2:end);
    
        %% Check dimensions
    
        if ~isequal(size(U_coarse), size(U_fine_common))
            error('Grid dimensions are incompatible for comparison.');
        end
    
        %% Compute solution difference
    
        D = U_fine_common - U_coarse;
    
        %% Compute difference metrics
    
        results.differences.absolute(q) = norm(D, 'fro');
    
        denominator = norm(U_coarse, 'fro');
    
        if denominator > 0
            results.differences.relative(q) = ...
                norm(D, 'fro') / denominator;
        else
            results.differences.relative(q) = norm(D, 'fro');
        end
    
        results.differences.maximum(q) = max(abs(D(:)));
    
        %% Display comparison
    
        fprintf('\nGrid comparison: %d -> %d\n', ...
            N_values(q), N_values(q+1));
    
        fprintf('Absolute difference: %e\n', ...
            results.differences.absolute(q));
    
        fprintf('Relative difference: %e\n', ...
            results.differences.relative(q));
    
        fprintf('Maximum difference:  %e\n', ...
            results.differences.maximum(q));
    
    end

    %% Compute observed convergence order

    results.comparisons.observed_order = zeros( ...
        1, number_of_comparisons - 1);

    for q = 1:number_of_comparisons-1

        D_coarse = results.differences.maximum(q);
        D_fine = results.differences.maximum(q+1);

        if D_coarse > 0 && D_fine > 0

            results.comparisons.observed_order(q) = ...
                log(D_coarse / D_fine) / log(2);
            
        else

            results.comparisons.observed_order(q) = NaN;
    end

    %% Organize grid convergence metrics

    results.comparisons.absolute_difference = ...
        results.differences.absolute;

    results.comparisons.relative_difference = ...
        results.differences.relative;

    results.comparisons.maximum_difference = ...
        results.differences.maximum;
end
