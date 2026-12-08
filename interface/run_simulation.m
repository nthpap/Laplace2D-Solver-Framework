%% ========================================================================
% FILE: run_simulation.m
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

function results = run_simulation(config, progressDialog)

    %% Validate Input

    if ~isstruct(config)
        error('Configuration must be a structure.');
    end

    if nargin < 2
        progressDialog = [];
    end

    required_fields = {'Lx', 'Ly', 'mode', 'boundary'};

    for k = 1:numel(required_fields)

        if ~isfield(config, required_fields{k})
            error('Missing configuration field: %s.', ...
                required_fields{k});
        end

    end

    %% Define Execution Parameters

    if strcmpi(config.mode, 'Preset')

        M_values = [10 20 40 80 160];

        methods = { ...
            'backslash', ...
            'gaussian', ...
            'lu', ...
            'jacobi', ...
            'gauss-seidel', ...
            'sor'};

    elseif strcmpi(config.mode, 'Manual')

        if ~isfield(config, 'M') || ~isfield(config, 'solver')
            error('Manual configuration requires M and solver.');
        end

        M_values = config.M;
        methods = {config.solver};

    else

        error('Unknown execution mode.');

    end

    %% Define Total Simulations

    total_runs = numel(M_values) * numel(methods);

    %% Define Boundary Sides

    sides = {'left', 'right', 'bottom', 'top'};

    %% Initialize Results

    results = struct();

    results.mode = config.mode;
    results.grids = M_values;
    results.methods = methods;

    results.runs = struct( ...
        'M', {}, ...
        'method', {}, ...
        'grid', {}, ...
        'solution', {}, ...
        'U', {}, ...
        'info', {}, ...
        'iterations', {}, ...
        'converged', {}, ...
        'residual', {}, ...
        'performance', {});

    run_index = 0;

    %% Execute Simulations

    for i = 1:numel(M_values)

        M = M_values(i);

        %% Create Problem

        problem = create_problem( ...
            config.Lx, config.Ly, M, M);

        %% Apply Boundary Conditions

        for k = 1:numel(sides)

            side = sides{k};

            problem = set_boundary_conditions( ...
                problem, ...
                side, ...
                config.boundary.(side).type, ...
                config.boundary.(side).func);

        end

        %% Assemble System

        assembly_timer = tic;

        grid = create_grid(problem);

        grid = number_interior_nodes(problem, grid);

        [A, b] = assemble_system(problem, grid);

        assembly_time = toc(assembly_timer);

        %% Execute Selected Solvers

        for j = 1:numel(methods)

            method = methods{j};

            %% Update Progress Message

            if ~isempty(progressDialog) && isvalid(progressDialog)

                progressDialog.Message = sprintf([ ...
                    'Executing simulation %d of %d.\n\n' ...
                    'Grid resolution: M = %d\n' ...
                    'Numerical solver: %s\n\n' ...
                    'Please wait while the results are being generated.'], ...
                    run_index + 1, total_runs, M, method);

                drawnow;

            end

            %% Solve System

            solver_timer = tic;

            [u, info] = solve_system(A, b, method, problem);

            solver_time = toc(solver_timer);

            %% Reconstruct Solution

            U = reconstruct_solution(problem, grid, u);

            %% Compute Residual

            residual = compute_residual(A, b, u);

            %% Compute Performance

            performance = compute_performance( ...
                assembly_time, solver_time);

            %% Store Iteration Information

            iterations = NaN;

            if isfield(info, 'iterations')
                iterations = info.iterations;
            end

            %% Store Convergence Information

            converged = info.converged;

            %% Store Results

            run_index = run_index + 1;

            run_result = struct();

            run_result.M = M;
            run_result.method = method;

            run_result.grid = grid;
            run_result.solution = u;
            run_result.U = U;

            run_result.info = info;
            run_result.iterations = iterations;
            run_result.converged = converged;

            run_result.residual = residual;
            run_result.performance = performance;

            results.runs(run_index) = run_result;

            %% Update Completed Simulations

            if ~isempty(progressDialog) && isvalid(progressDialog)

                progressDialog.Message = sprintf([ ...
                    'Completed %d of %d simulations.\n\n' ...
                    'Grid resolution: M = %d\n' ...
                    'Numerical solver: %s\n\n' ...
                    'Please wait while the remaining results are generated.'], ...
                    run_index, total_runs, M, method);

                drawnow;

            end

        end

    end

    %% Grid Convergence Study

    if strcmpi(config.mode, 'Preset')

        results.grid_convergence = ...
            grid_convergence_study(problem, 'backslash');

    end
    
    %% Select Solution for Display

    if strcmpi(config.mode, 'Preset')

        selected_index = find( ...
            [results.runs.M] == max(M_values) & ...
            strcmp({results.runs.method}, 'backslash'), ...
            1);

    else

        selected_index = 1;

    end

    results.selected = results.runs(selected_index);

    %% Solver Comparison Debug

    disp('===== SOLVER COMPARISON DEBUG =====');

    disp(['Total runs: ', num2str(numel(results.runs))]);

    disp('Grid resolutions:');
    disp([results.runs.M]);

    disp('Solver methods:');
    disp({results.runs.method});

    disp('==================================');

    %% Store Completion Information

    results.number_of_simulations = run_index;

    disp('===== RUNS CHECK =====')
    disp(numel(results.runs))

    disp('===== FIRST RUN STRUCTURE =====')
    disp(results.runs(1))

end

