%% ========================================================================
% FILE: validate_configuration.m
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


function [isValid, config, message] = validate_configuration(components)

    %% Initialize outputs
    
    isValid = false;
    config = struct();
    message = '';
    
    %% Validate domain dimensions
    
    Lx = components.lxField.Value;
    Ly = components.lyField.Value;
    
    if ~isnumeric(Lx) || ~isscalar(Lx) || ~isfinite(Lx) || Lx <= 0
        message = 'Domain length Lx must be a positive finite number.';
        return;
    end
    
    if ~isnumeric(Ly) || ~isscalar(Ly) || ~isfinite(Ly) || Ly <= 0
        message = 'Domain length Ly must be a positive finite number.';
        return;
    end
    
    %% Validate solution mode
    
    mode = components.modeDropdown.Value;
    
    valid_modes = {'Preset', 'Manual'};
    
    if ~any(strcmp(mode, valid_modes))
        message = 'Please select a valid solution mode.';
        return;
    end



    %% Validate boundary conditions

    sides = {'left', 'right', 'bottom', 'top'};

    valid_types = {'Dirichlet', 'Neumann'};

    config.boundary = struct();

    for k = 1:numel(sides)

        side = sides{k};

        type_field = [side, 'Type'];
        function_field = [side, 'Function'];

        %% Validate boundary type

        boundary_type = components.(type_field).Value;

        if ~any(strcmp(boundary_type, valid_types))
            message = sprintf('Invalid boundary type for %s.', side);
            return;
        end

        %% Validate boundary expression

        expression = strtrim(components.(function_field).Value);

        if isempty(expression)
            message = sprintf('Boundary function for %s cannot be empty.', side);
            return;
        end

        %% Determine independent variable

        if strcmp(side, 'left') || strcmp(side, 'right')
            variable = 'y';
            test_values = linspace(0, Ly, 5);
        else
            variable = 'x';
            test_values = linspace(0, Lx, 5);
        end

        %% Validate mathematical characters

        if isempty(regexp(expression, ...
                '^[0-9a-zA-Z_+\-*/^().,\s]*$', 'once'))

            message = sprintf('Invalid mathematical expression for %s.', side);
            return;
        end

        %% Validate identifiers

        identifiers = regexp(expression, '[A-Za-z_]\w*', 'match');

        allowed_identifiers = { ...
            variable, 'pi', ...
            'sin', 'cos', 'tan', ...
            'asin', 'acos', 'atan', ...
            'sinh', 'cosh', 'tanh', ...
            'exp', 'log', 'log10', ...
            'sqrt', 'abs', 'sign'};

        for q = 1:numel(identifiers)

            if ~any(strcmp(identifiers{q}, allowed_identifiers))

                message = sprintf( ...
                    'Unsupported identifier "%s" in boundary function for %s.', ...
                    identifiers{q}, side);

                return;

            end

        end

        %% Create and test function handle

        try

            boundary_function = str2func( ...
                ['@(', variable, ') ', expression]);

            values = boundary_function(test_values);

            if ~isnumeric(values) || ~isreal(values) || ...
                    ~isscalar(values) && numel(values) ~= numel(test_values) || ...
                    any(~isfinite(values(:)))

                error('Invalid boundary function output.');

            end

        catch

            message = sprintf( ...
                'Invalid boundary function for %s.', side);

            return;

        end

        %% Store validated boundary condition

        config.boundary.(side).type = boundary_type;
        config.boundary.(side).func = boundary_function;

    end

    
    %% Validate manual configuration
    
    if strcmp(mode, 'Manual')
    
        M = str2double(components.gridDropdown.Value);
    
        valid_grids = [10, 20, 40, 80, 160];
    
        if ~any(M == valid_grids)
            message = 'Please select a valid grid resolution.';
            return;
        end
    
        solver = components.solverDropdown.Value;
    
        valid_solvers = { ...
            'backslash', ...
            'gaussian', ...
            'lu', ...
            'jacobi', ...
            'gauss-seidel', ...
            'sor'};
    
        if ~any(strcmp(solver, valid_solvers))
            message = 'Please select a valid numerical solver.';
            return;
        end
    
        config.M = M;
        config.solver = solver;
    
    end
    
    %% Store validated configuration
    
    config.Lx = Lx;
    config.Ly = Ly;
    config.mode = mode;
    
    isValid = true;

end
