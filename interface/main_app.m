%% ========================================================================
% FILE: main_app.m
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
    
end
