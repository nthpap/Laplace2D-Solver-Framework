%% ========================================================================
% FILE: run_simulation.m
% 
% DESCRIPTION:
%
% Executes the numerical simulations defined by the user configuration
% in the Laplace2D Solver Framework.
%
% The simulation workflow includes:
%   1. Validate the supplied configuration.
%   2. Define the grid resolutions and numerical solvers.
%   3. Create the computational problem and apply boundary conditions.
%   4. Generate the computational grid and assemble the linear system.
%   5. Execute the selected numerical solvers.
%   6. Reconstruct the numerical solution and compute performance metrics.
%   7. Perform a grid convergence study in Preset mode.
%   8. Select the solution to be displayed in the results interface.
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

function results = run_simulation(config, progressDialog)

    %% Validate Input

    % Ensure that the configuration is provided as a structure.
    if ~isstruct(config)
        error('Configuration must be a structure.');
    end

    % Initialize the optional progress dialog when it is not provided.
    if nargin < 2
        progressDialog = [];
    end

    % Define the configuration fields required by all execution modes.
    required_fields = {'Lx', 'Ly', 'mode', 'boundary'};

    % Verify that all required configuration fields are present.
    for k = 1:numel(required_fields)

        if ~isfield(config, required_fields{k})

            error('Missing configuration field: %s.', ...
                required_fields{k});

        end

    end

    %% Define Execution Parameters

    % Configure the grid resolutions and numerical solvers
    % according to the selected execution mode.
    if strcmpi(config.mode, 'Preset')

        % Preset mode executes all supported grid resolutions
        % using all available numerical solvers.
        M_values = [10 20 40 80 160];

        methods = { ...
            'backslash', ...
            'gaussian', ...
            'lu', ...
            'jacobi', ...
            'gauss-seidel', ...
            'sor'};

    elseif strcmpi(config.mode, 'Manual')

        % Manual mode requires an explicitly selected grid
        % resolution and numerical solver.
        if ~isfield(config, 'M') || ~isfield(config, 'solver')

            error('Manual configuration requires M and solver.');

        end

        M_values = config.M;
        methods = {config.solver};

    else

        % Reject unsupported execution modes.
        error('Unknown execution mode.');

    end

    %% Define Total Simulations

    % Calculate the total number of solver executions.
    total_runs = numel(M_values) * numel(methods);

    %% Define Boundary Sides

    % Specify the four sides of the computational domain.
    sides = {'left', 'right', 'bottom', 'top'};

    %% Initialize Results

    % Initialize the structure that stores all simulation results.
    results = struct();

    results.mode = config.mode;
    results.grids = M_values;
    results.methods = methods;

    % Initialize the simulation results structure with the fields
    % that will be populated during execution.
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

    % Initialize the simulation counter.
    run_index = 0;

    %% Execute Simulations

    % Iterate over all selected grid resolutions.
    for i = 1:numel(M_values)

        M = M_values(i);

        %% Create Problem

        % Initialize the computational problem using the selected
        % domain dimensions and grid resolution.
        problem = create_problem( ...
            config.Lx, config.Ly, M, M);

        %% Apply Boundary Conditions

        % Assign the validated boundary condition definitions
        % to the corresponding sides of the computational domain.
        for k = 1:numel(sides)

            side = sides{k};

            problem = set_boundary_conditions( ...
                problem, ...
                side, ...
                config.boundary.(side).type, ...
                config.boundary.(side).func);

        end

        %% Assemble System

        % Measure the time required to generate the grid
        % and assemble the corresponding linear system.
        assembly_timer = tic;

        % Generate the computational grid.
        grid = create_grid(problem);

        % Assign indices to the interior grid nodes.
        grid = number_interior_nodes(problem, grid);

        % Assemble the coefficient matrix and right-hand-side vector.
        [A, b] = assemble_system(problem, grid);

        % Record the total assembly time.
        assembly_time = toc(assembly_timer);

        %% Execute Selected Solvers

        % Solve the assembled system using each selected numerical method.
        for j = 1:numel(methods)

            method = methods{j};

            %% Update Progress Message

            % Display the current simulation information when
            % a valid progress dialog has been provided.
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

            % Measure the execution time of the selected numerical solver.
            solver_timer = tic;

            [u, info] = solve_system(A, b, method, problem);

            solver_time = toc(solver_timer);

            %% Reconstruct Solution

            % Reconstruct the complete solution matrix, including
            % the boundary values.
            U = reconstruct_solution(problem, grid, u);

            %% Compute Residual

            % Calculate the residual metrics of the computed solution.
            residual = compute_residual(A, b, u);

            %% Compute Performance

            % Collect the assembly and solver execution times.
            performance = compute_performance( ...
                assembly_time, solver_time);

            %% Store Iteration Information

            % Initialize the iteration count as NaN for direct solvers
            % or methods that do not provide iteration information.
            iterations = NaN;

            % Retrieve the iteration count when available.
            if isfield(info, 'iterations')
                iterations = info.iterations;
            end

            %% Store Convergence Information

            % Retrieve the convergence status reported by the solver.
            converged = info.converged;

            %% Store Results

            % Increment the simulation counter.
            run_index = run_index + 1;

            % Initialize the structure for the current simulation.
            run_result = struct();

            % Store the grid resolution and numerical method.
            run_result.M = M;
            run_result.method = method;

            % Store the computational grid and numerical solution.
            run_result.grid = grid;
            run_result.solution = u;
            run_result.U = U;

            % Store solver information and convergence data.
            run_result.info = info;
            run_result.iterations = iterations;
            run_result.converged = converged;

            % Store residual and computational performance metrics.
            run_result.residual = residual;
            run_result.performance = performance;

            % Append the current simulation results.
            results.runs(run_index) = run_result;

            %% Update Completed Simulations

            % Update the progress message after completing the current run.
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

    % Perform a grid convergence study in Preset mode using
    % the backslash solver as the reference numerical method.
    if strcmpi(config.mode, 'Preset')

        results.grid_convergence = ...
            grid_convergence_study(problem, 'backslash');

    end

    %% Select Solution for Display

    % Select the numerical solution that will be displayed
    % in the results interface.
    if strcmpi(config.mode, 'Preset')

        % In Preset mode, display the backslash solution
        % corresponding to the finest grid resolution.
        selected_index = find( ...
            [results.runs.M] == max(M_values) & ...
            strcmp({results.runs.method}, 'backslash'), ...
            1);

    else

        % In Manual mode, only one simulation is executed.
        selected_index = 1;

    end

    % Store the selected simulation results.
    results.selected = results.runs(selected_index);

    %% Store Completion Information

    % Record the total number of completed simulations.
    results.number_of_simulations = run_index;

end