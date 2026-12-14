%% ========================================================================
% FILE: create_main_window.m
% 
% DESCRIPTION:
%
% Creates the main application window of the Laplace2D Solver Framework.
%
% The window is initialized with the application title, default dimensions,
% background color, and maximized display state.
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

function fig = create_main_window()

    %% Create Main Window
    
    % Initialize the application window with its title, default dimensions,
    % and background color.
    fig = uifigure( ...
        'Name', 'Laplace2D Solver Framework', ...
        'Position', [100 100 1200 800], ...
        'Color', [234 240 242] / 255);
    
    %% Configure Window Properties
    
    % Allow the application window to be resized.
    fig.Resize = 'on';
    
    % Display the application window in maximized state.
    fig.WindowState = 'maximized';

end
