%% ========================================================================
% FILE: plot_residual.m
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

function fig = plot_residual(residual)

    %% Validate input
    
    required_fields = {'absolute', 'relative', 'maximum'};
    
    for k = 1:length(required_fields)
    
        if ~isfield(residual, required_fields{k})
            error('Residual structure is missing field "%s".', ...
                required_fields{k});
        end
    
    end
    
    %% Extract residual metrics
    
    values = [residual.absolute, ...
        residual.relative, ...
        residual.maximum];
    
    labels = {'Absolute', 'Relative', 'Maximum'};
    
    %% Create residual plot
    
    fig = figure;
    
    bar(values);
    
    %% Configure plot appearance
    
    set(gca, 'XTick', 1:3, 'XTickLabel', labels);
    
    ylabel('Residual Value');
    
    title('Residual Metrics');
    
    ax = gca;
    ax.YScale = 'log';
    ax.XGrid = 'on';
    ax.YGrid = 'on';

end