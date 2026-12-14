%% ========================================================================
% FILE: validate_configuration.m
% 
% DESCRIPTION:
%
% Validates the user-provided configuration before executing a numerical
% simulation in the Laplace2D Solver Framework.
%
% The validation process includes:
%   1. Domain dimensions.
%   2. Selected solution mode.
%   3. Boundary condition types and mathematical expressions.
%   4. Grid resolution and numerical solver in Manual mode.
%
% Boundary expressions are converted into function handles and evaluated
% at representative points to verify their validity and output values.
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

function [isValid, config, message] = validate_configuration(components)

 %% Initialize Outputs

    % Initialize the validation status, configuration, and error message.
    isValid = false;
    config = struct();
    message = '';

    %% Validate Domain Dimensions

    % Retrieve the dimensions of the computational domain.
    Lx = components.lxField.Value;
    Ly = components.lyField.Value;

    % Ensure that the domain length along the x-axis is positive and finite.
    if ~isnumeric(Lx) || ~isscalar(Lx) || ~isfinite(Lx) || Lx <= 0

        message = 'Domain length Lx must be a positive finite number.';
        return;

    end

    % Ensure that the domain length along the y-axis is positive and finite.
    if ~isnumeric(Ly) || ~isscalar(Ly) || ~isfinite(Ly) || Ly <= 0

        message = 'Domain length Ly must be a positive finite number.';
        return;

    end

    %% Validate Solution Mode

    % Retrieve the selected solution mode.
    mode = components.modeDropdown.Value;

    % Define the supported solution modes.
    valid_modes = {'Preset', 'Manual'};

    % Ensure that a supported solution mode has been selected.
    if ~any(strcmp(mode, valid_modes))

        message = 'Please select a valid solution mode.';
        return;

    end

    %% Validate Boundary Conditions

    % Define the four sides of the computational domain and
    % the supported boundary condition types.
    sides = {'left', 'right', 'bottom', 'top'};
    valid_types = {'Dirichlet', 'Neumann'};

    % Initialize the structure that will store the validated
    % boundary condition definitions.
    config.boundary = struct();

    for k = 1:numel(sides)

        side = sides{k};

        % Construct the names of the corresponding UI components.
        type_field = [side, 'Type'];
        function_field = [side, 'Function'];

        %% Validate Boundary Type

        % Retrieve and validate the selected boundary condition type.
        boundary_type = components.(type_field).Value;

        if ~any(strcmp(boundary_type, valid_types))

            message = sprintf('Invalid boundary type for %s.', side);
            return;

        end

        %% Validate Boundary Expression

        % Retrieve the mathematical expression and remove
        % leading and trailing whitespace.
        expression = strtrim(components.(function_field).Value);

        % Ensure that a boundary expression has been provided.
        if isempty(expression)

            message = sprintf( ...
                'Boundary function for %s cannot be empty.', side);

            return;

        end

        %% Determine Independent Variable

        % Left and right boundaries are functions of y, whereas
        % bottom and top boundaries are functions of x.
        if strcmp(side, 'left') || strcmp(side, 'right')

            variable = 'y';
            test_values = linspace(0, Ly, 5);

        else

            variable = 'x';
            test_values = linspace(0, Lx, 5);

        end

        %% Validate Mathematical Characters

        % Allow only numerical values, mathematical identifiers,
        % supported operators, parentheses, commas, and whitespace.
        if isempty(regexp(expression, ...
                '^[0-9a-zA-Z_+\-*/^().,\s]*$', 'once'))

            message = sprintf( ...
                'Invalid mathematical expression for %s.', side);

            return;

        end

        %% Validate Identifiers

        % Extract all identifiers used in the expression.
        identifiers = regexp(expression, '[A-Za-z_]\w*', 'match');

        % Define the independent variable and supported mathematical
        % constants and functions.
        allowed_identifiers = { ...
            variable, 'pi', ...
            'sin', 'cos', 'tan', ...
            'asin', 'acos', 'atan', ...
            'sinh', 'cosh', 'tanh', ...
            'exp', 'log', 'log10', ...
            'sqrt', 'abs', 'sign'};

        % Reject identifiers that are not explicitly supported.
        for q = 1:numel(identifiers)

            if ~any(strcmp(identifiers{q}, allowed_identifiers))

                message = sprintf( ...
                    'Unsupported identifier "%s" in boundary function for %s.', ...
                    identifiers{q}, side);

                return;

            end

        end

        %% Create and Test Function Handle

        % Convert the validated expression into a MATLAB function handle
        % using the appropriate independent variable.
        try

            boundary_function = str2func( ...
                ['@(', variable, ') ', expression]);

            % Evaluate the function at representative points
            % across the corresponding boundary.
            values = boundary_function(test_values);

            % Verify that the function returns finite real numerical
            % values, either as a scalar or as an array compatible
            % with the test input.
            if ~isnumeric(values) || ~isreal(values) || ...
                    (~isscalar(values) && ...
                    numel(values) ~= numel(test_values)) || ...
                    any(~isfinite(values(:)))

                error('Invalid boundary function output.');

            end

        catch

            % Reject expressions that cannot be evaluated correctly.
            message = sprintf( ...
                'Invalid boundary function for %s.', side);

            return;

        end

        %% Store Validated Boundary Condition

        % Store the validated boundary type and its function handle.
        config.boundary.(side).type = boundary_type;
        config.boundary.(side).func = boundary_function;

    end

    %% Validate Manual Configuration

    % Additional parameters are required only when Manual mode is selected.
    if strcmp(mode, 'Manual')

        %% Validate Grid Resolution

        % Retrieve the selected grid resolution.
        M = str2double(components.gridDropdown.Value);

        % Define the supported grid resolutions.
        valid_grids = [10, 20, 40, 80, 160];

        % Ensure that the selected resolution belongs to the supported set.
        if ~any(M == valid_grids)

            message = 'Please select a valid grid resolution.';
            return;

        end

        %% Validate Numerical Solver

        % Retrieve the selected numerical solver.
        solver = components.solverDropdown.Value;

        % Define the supported numerical solvers.
        valid_solvers = { ...
            'backslash', ...
            'gaussian', ...
            'lu', ...
            'jacobi', ...
            'gauss-seidel', ...
            'sor'};

        % Ensure that a supported numerical solver has been selected.
        if ~any(strcmp(solver, valid_solvers))

            message = 'Please select a valid numerical solver.';
            return;

        end

        %% Store Manual Configuration

        % Store the selected grid resolution and numerical solver.
        config.M = M;
        config.solver = solver;

    end

    %% Store Validated Configuration

    % Store the domain dimensions and selected solution mode.
    config.Lx = Lx;
    config.Ly = Ly;
    config.mode = mode;

    % Mark the configuration as valid.
    isValid = true;

end