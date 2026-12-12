%% ========================================================================
% FILE: plot_grid_convergence.m
% 
% DESCRIPTION:
%
% Visualizes the grid convergence behavior of the numerical solution.
%
% The function generates two plots:
%   1. Solution differences (absolute, relative, and maximum) as functions
%      of the grid spacing, using logarithmic axes.
%   2. Observed convergence order across consecutive grid refinements,
%      together with a second-order reference line.
% 
% Inputs:
%   ax1     - Axes handle for the solution difference plot.
%   ax2     - Axes handle for the observed convergence order plot.
%   results - Structure containing the grid convergence metrics:
%             comparisons.h            : Grid spacing values.
%             comparisons.observed_order: Observed convergence orders.
%             differences.absolute     : Absolute solution differences.
%             differences.relative     : Relative solution differences.
%             differences.maximum      : Maximum solution differences.
%
% The first plot presents the solution differences using logarithmic
% axes, while the second plot displays the observed convergence order
% and a reference line corresponding to second-order convergence.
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

function plot_grid_convergence(ax1, ax2, results)

    %% Validate Input

    % Ensure that valid axes handles are provided for both plots.
    if ~isgraphics(ax1, 'axes') || ~isgraphics(ax2, 'axes')
        error('Valid axes handles must be provided.');
    end

    % Verify that the convergence results contain the required structures.
    if ~isfield(results, 'comparisons')
        error('Results structure is missing comparisons.');
    end

    if ~isfield(results, 'differences')
        error('Results structure is missing differences.');
    end

    %% Validate Comparison Fields

    % Define the comparison metrics required for visualization.
    required_comparisons = {'h', 'observed_order'};

    for k = 1:length(required_comparisons)

        if ~isfield(results.comparisons, required_comparisons{k})

            error('Comparisons structure is missing field "%s".', ...
                required_comparisons{k});

        end

    end

    %% Validate Difference Fields

    % Define the solution difference metrics required for visualization.
    required_differences = {'absolute', 'relative', 'maximum'};

    for k = 1:length(required_differences)

        if ~isfield(results.differences, required_differences{k})

            error('Differences structure is missing field "%s".', ...
                required_differences{k});

        end

    end

    %% Extract Convergence Metrics

    % Retrieve the grid spacing and the corresponding solution differences.
    h = results.comparisons.h;

    absolute = results.differences.absolute;
    relative = results.differences.relative;
    maximum = results.differences.maximum;

    % Retrieve the observed convergence orders.
    observed_order = results.comparisons.observed_order;

    %% Validate Data Dimensions

    % Ensure that all solution difference vectors have the same number
    % of elements as the grid spacing vector.
    if length(h) ~= length(absolute) || ...
       length(h) ~= length(relative) || ...
       length(h) ~= length(maximum)

        error('Grid spacing and difference dimensions are incompatible.');

    end

    %% Validate Convergence Data

    % The logarithmic difference plot requires positive difference values.
    % All grid spacing and difference values must also be finite.
    if any([absolute, relative, maximum] <= 0) || ...
       any(~isfinite([h, absolute, relative, maximum]))

        error('Invalid convergence data.');

    end

    %% Clear Axes

    % Remove previously displayed graphics from both axes.
    cla(ax1);
    cla(ax2);

    %% Plot Solution Differences

    % Display absolute, relative, and maximum differences against
    % the corresponding grid spacing using logarithmic axes.
    loglog(ax1, h, absolute, '-o', ...
        'Color', [0 0.4470 0.7410], ...
        'LineWidth', 1.5, ...
        'MarkerSize', 7);

    hold(ax1, 'on');

    loglog(ax1, h, relative, '-s', ...
        'Color', [0.8500 0.3250 0.0980], ...
        'LineWidth', 1.5, ...
        'MarkerSize', 7);

    loglog(ax1, h, maximum, '-^', ...
        'Color', [0.9290 0.6940 0.1250], ...
        'LineWidth', 1.5, ...
        'MarkerSize', 7);

    %% Display Grid Spacing Values

    % Annotate the absolute difference curve with the corresponding
    % grid spacing values.
    for k = 1:length(h)

        text(ax1, h(k), absolute(k)*1.15, ...
            sprintf('h = %.5g', h(k)), ...
            'HorizontalAlignment', 'center', ...
            'VerticalAlignment', 'bottom', ...
            'FontSize', 9);

    end

    % Configure the first plot labels, title, and legend.
    xlabel(ax1, 'Grid Spacing h');
    ylabel(ax1, 'Difference');

    title(ax1, 'Grid Convergence');

    legend(ax1, ...
        'Absolute Difference', ...
        'Relative Difference', ...
        'Maximum Difference', ...
        'Location', 'best');

    % Enable major and minor grid lines.
    ax1.XGrid = 'on';
    ax1.YGrid = 'on';
    ax1.XMinorGrid = 'on';
    ax1.YMinorGrid = 'on';

    hold(ax1, 'off');

    %% Plot Observed Convergence Order

    % Associate each observed convergence order with the corresponding
    % finer grid spacing used in the comparison.
    h_order = h(1:length(observed_order));

    % Plot the observed convergence orders.
    plot(ax2, h_order, observed_order, '-o', ...
        'LineWidth', 1.5, ...
        'MarkerSize', 7);

    hold(ax2, 'on');

    %% Add Second-Order Reference Line

    % Display a horizontal reference line corresponding to
    % second-order convergence.
    yline(ax2, 2, '--r', 'LineWidth', 1.2);

    % Annotate the second-order reference line.
    text(ax2, min(h_order), 2.0015, 'Second Order', ...
        'Color', 'r', ...
        'FontSize', 10, ...
        'HorizontalAlignment', 'left', ...
        'VerticalAlignment', 'bottom');

    %% Display Numerical Convergence Orders

    % Annotate each finite observed convergence order.
    for k = 1:length(observed_order)

        if isfinite(observed_order(k))

            text(ax2, h_order(k), observed_order(k) - 0.0015, ...
                sprintf('%.4f', observed_order(k)), ...
                'HorizontalAlignment', 'center', ...
                'VerticalAlignment', 'top', ...
                'FontSize', 9);

        end

    end

    % Configure the second plot labels and title.
    xlabel(ax2, 'Grid Spacing h');
    ylabel(ax2, 'Observed Order');

    title(ax2, 'Observed Convergence Order');

    % Set the vertical axis limits around the observed orders
    % and the second-order reference value.
    ylim(ax2, [min(observed_order) - 0.005, 2.005]);

    % Enable grid lines.
    ax2.XGrid = 'on';
    ax2.YGrid = 'on';

    hold(ax2, 'off');

end