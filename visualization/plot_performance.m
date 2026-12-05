%% ========================================================================
% FILE: plot_performance.m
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

function fig = plot_performance(performance)

    %% Validate input
    
    required_fields = {'assembly_time', ...
        'solver_time', ...
        'total_time'};
    
    for k = 1:length(required_fields)
    
        if ~isfield(performance, required_fields{k})
            error('Performance structure is missing field "%s".', ...
                required_fields{k});
        end
    
    end
    
    %% Extract performance metrics
    
    values = [performance.assembly_time, ...
        performance.solver_time, ...
        performance.total_time];
    
    labels = {'Assembly', 'Solver', 'Total'};
    
    %% Create performance plot
    
    fig = figure;
    
    bar(values);
    
    %% Configure plot appearance
    
    set(gca, 'XTick', 1:3, 'XTickLabel', labels);
    
    ylabel('Execution Time (seconds)');
    
    title('Computational Performance');
    
    ax = gca;
    ax.YGrid = 'on';
    ax.XGrid = 'on';

end