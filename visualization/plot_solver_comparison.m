%% ========================================================================
% FILE: plot_solver_comparison.m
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


function fig = plot_solver_comparison(comparison)

    %% Validate input

    required_fields = { ...
        'methods', ...
        'solver_times', ...
        'iterations', ...
        'residuals'};

    for k = 1:length(required_fields)

        if ~isfield(comparison, required_fields{k})
            error('Comparison structure is missing field "%s".', ...
                required_fields{k});
        end

    end

    residual_fields = {'absolute', 'relative', 'maximum'};

    for k = 1:length(residual_fields)

        if ~isfield(comparison.residuals, residual_fields{k})
            error('Residual structure is missing field "%s".', ...
                residual_fields{k});
        end

    end

    %% Extract comparison metrics

    methods = comparison.methods;
    solver_times = comparison.solver_times;
    iterations = comparison.iterations;

    residual_absolute = comparison.residuals.absolute;
    residual_relative = comparison.residuals.relative;
    residual_maximum = comparison.residuals.maximum;

    number_of_solvers = length(methods);

    %% Validate dimensions

    if length(solver_times) ~= number_of_solvers || ...
       length(iterations) ~= number_of_solvers || ...
       length(residual_absolute) ~= number_of_solvers || ...
       length(residual_relative) ~= number_of_solvers || ...
       length(residual_maximum) ~= number_of_solvers

        error('Solver comparison dimensions are incompatible.');

    end

    %% Create figure

    fig = figure;

    labels = methods;

    %% Plot solver execution times

    subplot(2,2,1);

    bar(solver_times);

    set(gca, 'XTick', 1:number_of_solvers, ...
        'XTickLabel', labels);

    ylabel('Time (seconds)');
    title('Solver Execution Time');

    ax = gca;
    ax.XGrid = 'on';
    ax.YGrid = 'on';

    %% Plot solver iterations

    subplot(2,2,2);

    bar(iterations);

    set(gca, 'XTick', 1:number_of_solvers, ...
        'XTickLabel', labels);

    ylabel('Number of Iterations');
    title('Solver Iterations');

    ax = gca;
    ax.XGrid = 'on';
    ax.YGrid = 'on';

    %% Plot absolute and relative residuals

    subplot(2,2,3);

    semilogy(1:number_of_solvers, residual_absolute, ...
        '-o', 'LineWidth', 1.5, 'MarkerSize', 6);

    hold on;

    semilogy(1:number_of_solvers, residual_relative, ...
        '-s', 'LineWidth', 1.5, 'MarkerSize', 6);

    set(gca, 'XTick', 1:number_of_solvers, ...
        'XTickLabel', labels);

    ylabel('Residual Value');
    title('Absolute and Relative Residuals');

    legend('Absolute', 'Relative', 'Location', 'best');

    ax = gca;
    ax.XGrid = 'on';
    ax.YGrid = 'on';

    hold off;

    %% Plot maximum residual

    subplot(2,2,4);

    semilogy(1:number_of_solvers, residual_maximum, ...
        '-^', 'LineWidth', 1.5, 'MarkerSize', 6);

    set(gca, 'XTick', 1:number_of_solvers, ...
        'XTickLabel', labels);

    ylabel('Maximum Residual');
    title('Maximum Residual');

    ax = gca;
    ax.XGrid = 'on';
    ax.YGrid = 'on';

end
