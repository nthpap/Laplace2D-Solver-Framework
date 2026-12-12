%% ========================================================================
% FILE: grid_convergence_study.m
% 
% DESCRIPTION:
%
% Evaluates numerical solution convergence
% across progressively refined computational grids.
%
% Inputs:
%   problem - Structure defining the computational domain,
%             grid parameters, and boundary conditions.
%   method  - Numerical solver used for each grid configuration.
%
% Output:
%   results - Structure containing:
%             method       : Selected numerical solver.
%             grid_sizes   : Number of grid intervals for each grid.
%             h_values     : Maximum grid spacing for each grid.
%             solutions    : Numerical solutions on all grids.
%             solver_info  : Solver information for each grid.
%             comparisons  : Grid pairs and observed convergence orders.
%             differences : Absolute, relative, and maximum differences.
%
% The problem is solved on a sequence of uniformly refined grids.
% Consecutive solutions are compared at their common grid nodes
% to evaluate the convergence of the numerical approximations.
%
% The observed convergence order is estimated using the maximum
% difference between consecutive grid solutions.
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

function results = grid_convergence_study(problem, method)

    %% Define Grid Configurations
    
        % Specify the number of grid intervals used in the convergence study.
        N_values = [10 20 40 80 160];
    
        number_of_grids = length(N_values);
    
        %% Initialize Results Structure
    
        % Store the selected solver and the grid configurations.
        results = struct();
    
        results.method = method;
        results.grid_sizes = N_values;
        results.h_values = zeros(1, number_of_grids);
    
        % Initialize containers for numerical solutions and solver information.
        results.solutions = cell(1, number_of_grids);
        results.solver_info = cell(1, number_of_grids);
    
        %% Solve the Problem on Each Grid
    
        for q = 1:number_of_grids
    
            %% Update Grid Parameters
    
            % Create a separate problem configuration for the current grid.
            problem_q = problem;
    
            problem_q.grid.M = N_values(q);
            problem_q.grid.N = N_values(q);
    
            % Calculate the spatial step sizes for the current grid.
            Lx = problem.domain.xmax - problem.domain.xmin;
            Ly = problem.domain.ymax - problem.domain.ymin;
    
            problem_q.grid.hx = Lx / N_values(q);
            problem_q.grid.hy = Ly / N_values(q);
    
            %% Create Computational Grid
    
            % Generate the grid coordinates and computational grid structure.
            grid_q = create_grid(problem_q);
    
            %% Number Interior Nodes
    
            % Assign indices to the interior grid nodes.
            grid_q = number_interior_nodes(problem_q, grid_q);
    
            %% Assemble Linear System
    
            % Construct the coefficient matrix and right-hand-side vector.
            [A_q, b_q] = assemble_system(problem_q, grid_q);
    
            %% Solve Linear System
    
            % Display the grid currently being processed.
            fprintf('Solving grid N = %d\n', N_values(q));
    
            % Execute the selected numerical solver.
            [u_q, info_q] = solve_system(A_q, b_q, method);
    
            %% Reconstruct Numerical Solution
    
            % Recover the solution over the entire computational domain,
            % including the boundary nodes.
            U_q = reconstruct_solution(problem_q, grid_q, u_q);
    
            %% Store Results
    
            % Store the numerical solution and associated solver information.
            results.solutions{q} = U_q;
            results.solver_info{q} = info_q;
    
            % Store the maximum spatial grid spacing.
            results.h_values(q) = max( ...
                problem_q.grid.hx, problem_q.grid.hy);
    
        end
    
        %% Compare Consecutive Grid Solutions
    
        % Determine the number of consecutive grid comparisons.
        number_of_comparisons = number_of_grids - 1;
    
        % Store the coarse and fine grid sizes for each comparison.
        results.comparisons.grid_coarse = N_values(1:end-1);
        results.comparisons.grid_fine = N_values(2:end);
    
        % Associate each comparison with the finer grid spacing.
        results.comparisons.h = results.h_values(2:end);
    
        % Initialize the solution difference metrics.
        results.differences.absolute = zeros(1, number_of_comparisons);
        results.differences.relative = zeros(1, number_of_comparisons);
        results.differences.maximum = zeros(1, number_of_comparisons);
    
        for q = 1:number_of_comparisons
    
            %% Extract Consecutive Numerical Solutions
    
            % Retrieve the solutions corresponding to the coarse and fine grids.
            U_coarse = results.solutions{q};
            U_fine = results.solutions{q+1};
    
            %% Restrict Fine-Grid Solution to Common Nodes
    
            % Extract the fine-grid solution at the nodes shared with
            % the coarse grid.
            U_fine_common = U_fine(1:2:end, 1:2:end);
    
            %% Check Grid Compatibility
    
            % Ensure that both solutions have matching dimensions before
            % computing their difference.
            if ~isequal(size(U_coarse), size(U_fine_common))
                error('Grid dimensions are incompatible for comparison.');
            end
    
            %% Compute Solution Difference
    
            % Calculate the difference between the two numerical solutions
            % at their common grid nodes.
            D = U_fine_common - U_coarse;
    
            %% Compute Difference Metrics
    
            % Calculate the Frobenius norm of the solution difference.
            results.differences.absolute(q) = norm(D, 'fro');
    
            % Calculate the relative difference with respect to the
            % coarse-grid solution.
            denominator = norm(U_coarse, 'fro');
    
            if denominator > 0
    
                results.differences.relative(q) = ...
                    norm(D, 'fro') / denominator;
    
            else
    
                % Use the absolute difference when the coarse-grid solution
                % has zero Frobenius norm.
                results.differences.relative(q) = norm(D, 'fro');
    
            end
    
            % Calculate the maximum absolute difference between grid solutions.
            results.differences.maximum(q) = max(abs(D(:)));
    
            %% Display Comparison Results
    
            % Report the difference metrics for the current grid pair.
            fprintf('\nGrid comparison: %d -> %d\n', ...
                N_values(q), N_values(q+1));
    
            fprintf('Absolute difference: %e\n', ...
                results.differences.absolute(q));
    
            fprintf('Relative difference: %e\n', ...
                results.differences.relative(q));
    
            fprintf('Maximum difference:  %e\n', ...
                results.differences.maximum(q));
    
        end
    
        %% Compute Observed Convergence Order
    
        % Estimate the convergence order using consecutive maximum
        % solution differences and the factor-of-two grid refinement.
        results.comparisons.observed_order = zeros( ...
            1, number_of_comparisons - 1);
    
        for q = 1:number_of_comparisons-1
    
            D_coarse = results.differences.maximum(q);
            D_fine = results.differences.maximum(q+1);
    
            if D_coarse > 0 && D_fine > 0
    
                results.comparisons.observed_order(q) = ...
                    log(D_coarse / D_fine) / log(2);
    
            else
    
                % The convergence order cannot be estimated when either
                % consecutive solution difference is zero.
                results.comparisons.observed_order(q) = NaN;
    
            end
    
        end
    
        %% Organize Grid Convergence Metrics
    
        % Provide direct access to the solution difference metrics
        % through the comparisons structure.
        results.comparisons.absolute_difference = ...
            results.differences.absolute;
    
        results.comparisons.relative_difference = ...
            results.differences.relative;
    
        results.comparisons.maximum_difference = ...
            results.differences.maximum;   
end