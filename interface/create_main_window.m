%% ========================================================================
% FILE: create_main_window.m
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

function fig = create_main_window()

    %% Create Main Window
    
    fig = uifigure( ...
        'Name', 'Laplace2D Solver Framework', ...
        'Position', [100 100 1200 800], ...
        'Color', [234 240 242] / 255);
    
    %% Window Properties
    
    fig.Resize = 'on';
    fig.WindowState = 'maximized';

end
