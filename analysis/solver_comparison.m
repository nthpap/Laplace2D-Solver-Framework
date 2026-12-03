%% ========================================================================
% FILE: solver_comparison.m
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

function comparison = solver_comparison(solver_results)

    %% Validate input
    
    if isempty(solver_results)
        error('At least one solver result must be provided.');
    end

    %% Validate solver result fields

    required_fields = { ...
        'method', ...
        'solver_time', ...
        'iterations', ...
        'residual'};

    for k = 1:numel(solver_results)

        for q = 1:length(required_fields)

            if ~isfield(solver_results(k), required_fields{q})

                error('Missing field "%s" in solver result %d.', ...
                    required_fields{q}, k);
            end
        end
    end

    %% Validate residual fields

    required_residual_fields = { ...
        'absolute', ...
        'relative', ...
        'maximum'};

    for k = 1:numel(solver_results)

        for q = 1:length(required_residual_fields)

            if ~isfield(solver_results(k).residual, ...
                    required_residual_fields{q})

                error('Missing residual field "%s" in solver result %d.', ...
                    required_residual_fields{q}, k);

            end

        end

    end

    %% Initialize comparison structure

    number_of_solvers = numel(solver_results);

    comparison = struct();

    comparison.methods = cell(1, number_of_solvers);

    comparison.solver_times = zeros(1, number_of_solvers);

    comparison.iterations = NaN(1, number_of_solvers);

    comparison.residuals.absolute = zeros(1, number_of_solvers);
    comparison.residuals.relative = zeros(1, number_of_solvers);
    comparison.residuals.maximum = zeros(1, number_of_solvers);

    %% Store solver results

    for k = 1:number_of_solvers

        comparison.methods{k} = solver_results(k).method;

        comparison.solver_times(k) = solver_results(k).solver_time;

        comparison.iterations(k) = solver_results(k).iterations;

        comparison.residuals.absolute(k) = ...
            solver_results(k).residual.absolute;

        comparison.residuals.relative(k) = ...
            solver_results(k).residual.relative;

        comparison.residuals.maximum(k) = ...
            solver_results(k).residual.maximum;

    end

end