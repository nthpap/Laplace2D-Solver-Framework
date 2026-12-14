%% ========================================================================
% FILE: main_app.m
% 
% DESCRIPTION:
%
% Initializes and launches the graphical user interface of the
% Laplace2D Solver Framework.
%
% The application startup consists of three steps:
%   1. Create the main application window.
%   2. Initialize the configuration screen.
%   3. Connect the Next button to its corresponding callback.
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

function main_app()

    %% Create Main Window
    
    fig = create_main_window();
    
    %% Create Configuration Screen
    
    components = create_configuration_screen(fig);
    
    %% Configure Next Button
    
    components.nextButton.ButtonPushedFcn = ...
        @(src, event) next_button_callback(fig, components);
    
    end
    
    
    %% Next Button Callback
    
    function next_button_callback(fig, components)
    
    %% Validate Configuration
    
    [isValid, config, message] = ...
        validate_configuration(components);
    
    %% Handle Validation Result
    
    if ~isValid
    
        uialert(fig, message, 'Invalid Configuration');
        return;
    
    end
    
    %% Store Configuration
    
    fig.UserData.config = config;
    

    %% Execute Simulation

    progressDialog = [];

    try

        %% Display Progress Dialog for Preset Mode

        if strcmpi(config.mode, 'Preset')

            progressDialog = uiprogressdlg(fig, ...
                'Title', 'Running Preset Simulations', ...
                'Message', sprintf([ ...
                'Executing 30 numerical simulations.\n\n' ...
                '5 grid resolutions × 6 numerical solvers.\n\n' ...
                'Please wait while the results are being generated.']), ...
                'Indeterminate', 'on', ...
                'Cancelable', 'off');

            drawnow;

        end

        %% Run Simulation

        results = run_simulation(config);

        %% Close Progress Dialog

        if ~isempty(progressDialog) && isvalid(progressDialog)
            close(progressDialog);
        end

        %% Store Simulation Results

        fig.UserData.results = results;

        %% Display Results Screen

        create_results_screen(fig);

    catch ME

        %% Close Progress Dialog if Necessary

        if ~isempty(progressDialog) && isvalid(progressDialog)
            close(progressDialog);
        end

        uialert(fig, ME.message, 'Simulation Error');

    end
end

