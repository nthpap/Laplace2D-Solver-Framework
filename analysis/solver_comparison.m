%% ========================================================================
% FILE: solver_comparison.m
% 
% DESCRIPTION:
%
% Organizes performance metrics for multiple solvers.
%
% Input:
%   solver_results - Structure array containing the results obtained
%                    from each numerical solver. Each element must include:
%                    method      : Name of the numerical solver.
%                    solver_time : Time required to solve the system.
%                    iterations  : Number of iterations performed.
%                    residual    : Structure containing the residual metrics.
%
% Output:
%   comparison - Structure containing the aggregated solver results:
%                methods       : Names of the numerical solvers.
%                solver_times  : Execution times.
%                iterations    : Number of iterations.
%                residuals     : Absolute, relative, and maximum residuals.
%
% The function validates the availability of all required fields before
% extracting and organizing the corresponding performance metrics.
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

function comparison = solver_comparison(solver_results)
   
    %% Validate Input

    % Ensure that at least one solver result has been provided.
    if isempty(solver_results)
        error('At least one solver result must be provided.');
    end

    %% Validate Solver Result Fields

    % Define the fields required for each solver result.
    required_fields = { ...
        'method', ...
        'solver_time', ...
        'iterations', ...
        'residual'};

    % Check that every solver result contains all required fields.
    for k = 1:numel(solver_results)

        for q = 1:length(required_fields)

            if ~isfield(solver_results(k), required_fields{q})

                error('Missing field "%s" in solver result %d.', ...
                    required_fields{q}, k);

            end

        end

    end

    %% Validate Residual Fields

    % Define the residual metrics required for each solver.
    required_residual_fields = { ...
        'absolute', ...
        'relative', ...
        'maximum'};

    % Verify that all residual structures contain the required metrics.
    for k = 1:numel(solver_results)

        for q = 1:length(required_residual_fields)

            if ~isfield(solver_results(k).residual, ...
                    required_residual_fields{q})

                error('Missing residual field "%s" in solver result %d.', ...
                    required_residual_fields{q}, k);

            end

        end

    end

    %% Initialize Comparison Structure

    % Determine the total number of numerical solvers being compared.
    number_of_solvers = numel(solver_results);

    % Initialize the structure that will contain the aggregated results.
    comparison = struct();

    % Initialize storage for solver names and execution times.
    comparison.methods = cell(1, number_of_solvers);
    comparison.solver_times = zeros(1, number_of_solvers);

    % Initialize iteration counts with NaN values.
    comparison.iterations = NaN(1, number_of_solvers);

    % Initialize storage for the residual metrics.
    comparison.residuals.absolute = zeros(1, number_of_solvers);
    comparison.residuals.relative = zeros(1, number_of_solvers);
    comparison.residuals.maximum = zeros(1, number_of_solvers);

    %% Store Solver Results

    % Extract and organize the performance metrics of each solver.
    for k = 1:number_of_solvers

        % Store the numerical solver name.
        comparison.methods{k} = solver_results(k).method;

        % Store the corresponding execution time.
        comparison.solver_times(k) = solver_results(k).solver_time;

        % Store the number of iterations performed.
        comparison.iterations(k) = solver_results(k).iterations;

        % Store the absolute, relative, and maximum residuals.
        comparison.residuals.absolute(k) = ...
            solver_results(k).residual.absolute;

        comparison.residuals.relative(k) = ...
            solver_results(k).residual.relative;

        comparison.residuals.maximum(k) = ...
            solver_results(k).residual.maximum;

    end

end