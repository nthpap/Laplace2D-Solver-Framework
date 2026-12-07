%% ========================================================================
% FILE: plot_grid_convergence.m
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


function plot_grid_convergence(ax1, ax2, results)

    %% Validate Input

    if ~isgraphics(ax1, 'axes') || ~isgraphics(ax2, 'axes')
        error('Valid axes handles must be provided.');
    end

    if ~isfield(results, 'comparisons')
        error('Results structure is missing comparisons.');
    end

    if ~isfield(results, 'differences')
        error('Results structure is missing differences.');
    end

    required_comparisons = {'h', 'observed_order'};

    for k = 1:length(required_comparisons)

        if ~isfield(results.comparisons, required_comparisons{k})
            error('Comparisons structure is missing field "%s".', ...
                required_comparisons{k});
        end

    end

    required_differences = {'absolute', 'relative', 'maximum'};

    for k = 1:length(required_differences)

        if ~isfield(results.differences, required_differences{k})
            error('Differences structure is missing field "%s".', ...
                required_differences{k});
        end

    end

    %% Extract Convergence Metrics

    h = results.comparisons.h;

    absolute = results.differences.absolute;
    relative = results.differences.relative;
    maximum = results.differences.maximum;

    observed_order = results.comparisons.observed_order;

    %% Validate Dimensions

    if length(h) ~= length(absolute) || ...
       length(h) ~= length(relative) || ...
       length(h) ~= length(maximum)

        error('Grid spacing and difference dimensions are incompatible.');

    end

    if any([absolute, relative, maximum] <= 0) || ...
       any(~isfinite([h, absolute, relative, maximum]))

        error('Invalid convergence data.');

    end

    %% Clear Axes

    cla(ax1);
    cla(ax2);

    %% Plot Solution Differences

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

    for k = 1:length(h)

        text(ax1, h(k), absolute(k)*1.15, ...
            sprintf('h = %.5g', h(k)), ...
            'HorizontalAlignment', 'center', ...
            'VerticalAlignment', 'bottom', ...
            'FontSize', 9);

    end

    xlabel(ax1, 'Grid Spacing h');
    ylabel(ax1, 'Difference');

    title(ax1, 'Grid Convergence');

    legend(ax1, ...
        'Absolute Difference', ...
        'Relative Difference', ...
        'Maximum Difference', ...
        'Location', 'best');

    ax1.XGrid = 'on';
    ax1.YGrid = 'on';
    ax1.XMinorGrid = 'on';
    ax1.YMinorGrid = 'on';

    hold(ax1, 'off');

    %% Plot Observed Convergence Order

    h_order = h(1:length(observed_order));

    plot(ax2, h_order, observed_order, '-o', ...
        'LineWidth', 1.5, ...
        'MarkerSize', 7);

    hold(ax2, 'on');

    %% Second-Order Reference Line

    yline(ax2, 2, '--r', 'LineWidth', 1.2);

    text(ax2, min(h_order), 2.0015, 'Second Order', ...
        'Color', 'r', ...
        'FontSize', 10, ...
        'HorizontalAlignment', 'left', ...
        'VerticalAlignment', 'bottom');

    %% Display Numerical Orders

    for k = 1:length(observed_order)

        if isfinite(observed_order(k))

            text(ax2, h_order(k), observed_order(k) - 0.0015, ...
                sprintf('%.4f', observed_order(k)), ...
                'HorizontalAlignment', 'center', ...
                'VerticalAlignment', 'top', ...
                'FontSize', 9);

        end

    end

    xlabel(ax2, 'Grid Spacing h');
    ylabel(ax2, 'Observed Order');

    title(ax2, 'Observed Convergence Order');

    ylim(ax2, [min(observed_order) - 0.005, 2.005]);

    ax2.XGrid = 'on';
    ax2.YGrid = 'on';

    hold(ax2, 'off');

end


% function fig = plot_grid_convergence(results)
% 
%     %% Validate input
% 
%     if ~isfield(results, 'comparisons')
%         error('Results structure is missing comparisons.');
%     end
% 
%     if ~isfield(results, 'differences')
%         error('Results structure is missing differences.');
%     end
% 
%     required_comparisons = {'h', 'observed_order'};
% 
%     for k = 1:length(required_comparisons)
% 
%         if ~isfield(results.comparisons, required_comparisons{k})
%             error('Comparisons structure is missing field "%s".', ...
%                 required_comparisons{k});
%         end
% 
%     end
% 
%     required_differences = {'absolute', 'relative', 'maximum'};
% 
%     for k = 1:length(required_differences)
% 
%         if ~isfield(results.differences, required_differences{k})
%             error('Differences structure is missing field "%s".', ...
%                 required_differences{k});
%         end
% 
%     end
% 
%     %% Extract convergence metrics
% 
%     h = results.comparisons.h;
% 
%     absolute = results.differences.absolute;
%     relative = results.differences.relative;
%     maximum = results.differences.maximum;
% 
%     observed_order = results.comparisons.observed_order;
% 
%     %% Validate dimensions
% 
%     if length(h) ~= length(absolute) || ...
%        length(h) ~= length(relative) || ...
%        length(h) ~= length(maximum)
% 
%         error('Grid spacing and difference dimensions are incompatible.');
% 
%     end
% 
%     if any([absolute, relative, maximum] <= 0)
%         error('Difference values must be positive for logarithmic plotting.');
%     end
% 
%     if any(~isfinite([h, absolute, relative, maximum]))
%         error('Convergence data contain non-finite values.');
%     end
% 
%     %% Create figure
% 
%     fig = figure;
% 
%     %% Plot solution differences
% 
%     subplot(2,1,1);
% 
%     loglog(h, absolute, '-o', 'LineWidth', 1.5, ...
%         'MarkerSize', 7);
% 
%     hold on;
% 
%     loglog(h, relative, '-s', 'LineWidth', 1.5, ...
%         'MarkerSize', 7);
% 
%     loglog(h, maximum, '-^', 'LineWidth', 1.5, ...
%         'MarkerSize', 7);
% 
%     % Display grid spacing values above absolute difference markers
% 
%     for k = 1:length(h)
% 
%         text(h(k), absolute(k)*1.15, ...
%             sprintf('h = %.5g', h(k)), ...
%             'HorizontalAlignment', 'center', ...
%             'VerticalAlignment', 'bottom', ...
%             'FontSize', 9);
% 
%     end
% 
%     xlabel('Grid Spacing h');
%     ylabel('Difference');
% 
%     title('Grid Convergence');
% 
%     legend('Absolute Difference', ...
%            'Relative Difference', ...
%            'Maximum Difference', ...
%            'Location', 'best');
% 
%     ax1 = gca;
%     ax1.XGrid = 'on';
%     ax1.YGrid = 'on';
%     ax1.XMinorGrid = 'on';
%     ax1.YMinorGrid = 'on';
% 
%     hold off;
% 
%     %% Plot observed convergence order
% 
%     subplot(2,1,2);
% 
%     h_order = h(1:length(observed_order));
% 
%     plot(h_order, observed_order, '-o', ...
%          'LineWidth', 1.5, ...
%          'MarkerSize', 7);
% 
%     hold on;
% 
%     % Reference line for second-order convergence
% 
%     yline(2, '--r', 'LineWidth', 1.2);
% 
%     % Reference line label
% 
%     text(min(h_order), 2.0015, 'Second Order', ...
%         'Color', 'r', ...
%         'FontSize', 10, ...
%         'HorizontalAlignment', 'left', ...
%         'VerticalAlignment', 'bottom');
% 
%     % Display numerical convergence orders
% 
%     for k = 1:length(observed_order)
% 
%         if isfinite(observed_order(k))
% 
%             text(h_order(k), observed_order(k) - 0.0015, ...
%                 sprintf('%.4f', observed_order(k)), ...
%                 'HorizontalAlignment', 'center', ...
%                 'VerticalAlignment', 'top', ...
%                 'FontSize', 9);
% 
%         end
% 
%     end
% 
%     xlabel('Grid Spacing h');
%     ylabel('Observed Order');
% 
%     title('Observed Convergence Order');
% 
%     ylim([min(observed_order) - 0.005, 2.005]);
% 
%     ax2 = gca;
%     ax2.XGrid = 'on';
%     ax2.YGrid = 'on';
% 
%     hold off;
% 
% end

