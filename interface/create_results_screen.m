%% ========================================================================
% FILE: create_results_screen.m
% 
% DESCRIPTION:
%
% Creates the numerical results screen of the Laplace2D Solver Framework.
%
% The screen presents the results of the numerical simulation through
% the following sections:
%   1. Problem Overview.
%   2. Execution Mode.
%   3. Numerical Solution.
%   4. Grid Convergence.
%   5. Residual Analysis.
%   6. Computational Performance.
%   7. Solver Comparison.
%
% The displayed information is retrieved from the configuration and
% simulation results stored in the main application figure.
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

function components = create_results_screen(fig)

    %% Clear Existing Components

    % Remove the configuration screen before creating the results screen.
    delete(fig.Children);

    %% Main Layout

    % Create the main three-row layout:
    %   Row 1: Results header.
    %   Row 2: Scrollable results content.
    %   Row 3: Application footer.
    mainLayout = uigridlayout(fig, [3 1]);

    mainLayout.RowHeight = {65, '1x', 45};
    mainLayout.ColumnWidth = {'1x'};
    mainLayout.Padding = [25 15 25 15];
    mainLayout.RowSpacing = 10;
    mainLayout.BackgroundColor = [234 240 242] / 255;

    %% Header

    % Create the results screen title.
    header = uilabel(mainLayout);

    header.Text = 'Numerical Results';
    header.FontSize = 22;
    header.FontWeight = 'bold';
    header.HorizontalAlignment = 'center';
    header.VerticalAlignment = 'center';
    header.BackgroundColor = [27 43 58] / 255;
    header.FontColor = [1 1 1];

    header.Layout.Row = 1;
    header.Layout.Column = 1;

    %% Results Content Panel

    % Create the main panel containing all numerical results.
    contentPanel = uipanel(mainLayout);

    contentPanel.Title = 'Numerical Results';
    contentPanel.FontSize = 16;
    contentPanel.FontWeight = 'bold';
    contentPanel.ForegroundColor = [40 91 98] / 255;
    contentPanel.BackgroundColor = [1 1 1];

    contentPanel.Layout.Row = 2;
    contentPanel.Layout.Column = 1;

    %% Content Layout

    % Create the layout that contains the scrollable results area.
    contentLayout = uigridlayout(contentPanel, [1 1]);

    contentLayout.Padding = [5 5 5 5];
    contentLayout.BackgroundColor = [1 1 1];

    %% Scrollable Panel

    % Allow the user to navigate through all results when
    % the available application window height is insufficient.
    scrollPanel = uipanel(contentLayout);

    scrollPanel.BorderType = 'none';
    scrollPanel.Scrollable = 'on';
    scrollPanel.AutoResizeChildren = 'off';

    scrollPanel.Layout.Row = 1;
    scrollPanel.Layout.Column = 1;

    %% Inner Content Panel

    % Create the panel that holds the complete results layout.
    innerPanel = uipanel(scrollPanel);

    innerPanel.BorderType = 'none';
    innerPanel.BackgroundColor = [234 240 242] / 255;
    innerPanel.Position = [0 0 1000 1940];

    %% Results Layout

    % Arrange the seven results sections vertically.
    resultsLayout = uigridlayout(innerPanel, [7 1]);

    resultsLayout.RowHeight = ...
        {320, 120, 520, 350, 150, 150, 150};

    resultsLayout.ColumnWidth = {'1x'};
    resultsLayout.Padding = [10 10 10 10];
    resultsLayout.RowSpacing = 15;
    resultsLayout.BackgroundColor = [234 240 242] / 255;

    %% Adjust Content Width When Window Resizes

    % Keep the inner results panel aligned with the available
    % width of the scrollable container.
    scrollPanel.SizeChangedFcn = ...
        @(src,event) resize_results_content(src, innerPanel);

    %% Problem Overview

    % Create the section summarizing the computational problem.
    overviewPanel = uipanel(resultsLayout);

    overviewPanel.Title = 'Problem Overview';
    overviewPanel.FontSize = 14;
    overviewPanel.FontWeight = 'bold';
    overviewPanel.ForegroundColor = [40 91 98] / 255;
    overviewPanel.BackgroundColor = [247 250 250] / 255;

    overviewPanel.Layout.Row = 1;
    overviewPanel.Layout.Column = 1;

    %% Overview Main Layout

    % Divide the overview into two sections:
    %   Row 1: Domain dimensions and boundary conditions.
    %   Row 2: Governing equation.
    overviewLayout = uigridlayout(overviewPanel, [2 1]);

    overviewLayout.RowHeight = {180, 75};
    overviewLayout.ColumnWidth = {'1x'};
    overviewLayout.Padding = [10 10 10 10];
    overviewLayout.RowSpacing = 10;

    %% Upper Section Layout

    % Arrange the domain and boundary condition panels side by side.
    upperLayout = uigridlayout(overviewLayout, [1 2]);

    upperLayout.ColumnWidth = {180, '1x'};
    upperLayout.RowHeight = {'1x'};
    upperLayout.ColumnSpacing = 10;
    upperLayout.Padding = [0 0 0 0];

    upperLayout.Layout.Row = 1;
    upperLayout.Layout.Column = 1;

    %% Domain Panel

    % Create the panel displaying the computational domain dimensions.
    domainPanel = uipanel(upperLayout);

    domainPanel.Title = 'Domain';
    domainPanel.FontWeight = 'bold';
    domainPanel.ForegroundColor = [40 91 98] / 255;
    domainPanel.BackgroundColor = [1 1 1];

    domainPanel.Layout.Row = 1;
    domainPanel.Layout.Column = 1;

    %% Domain Layout

    % Arrange the x- and y-axis dimensions in two rows.
    domainLayout = uigridlayout(domainPanel, [2 2]);

    domainLayout.RowHeight = {'1x', '1x'};
    domainLayout.ColumnWidth = {65, '1x'};
    domainLayout.Padding = [10 10 10 10];
    domainLayout.RowSpacing = 5;

    %% X-Axis

    % Create the label and value for the x-axis domain length.
    xAxisLabel = uilabel(domainLayout);

    xAxisLabel.Text = 'X-axis:';
    xAxisLabel.FontWeight = 'bold';

    xAxisLabel.Layout.Row = 1;
    xAxisLabel.Layout.Column = 1;

    xAxisValue = uilabel(domainLayout);

    xAxisValue.Text = 'Lx = -';

    xAxisValue.Layout.Row = 1;
    xAxisValue.Layout.Column = 2;

    %% Y-Axis

    % Create the label and value for the y-axis domain length.
    yAxisLabel = uilabel(domainLayout);

    yAxisLabel.Text = 'Y-axis:';
    yAxisLabel.FontWeight = 'bold';

    yAxisLabel.Layout.Row = 2;
    yAxisLabel.Layout.Column = 1;

    yAxisValue = uilabel(domainLayout);

    yAxisValue.Text = 'Ly = -';

    yAxisValue.Layout.Row = 2;
    yAxisValue.Layout.Column = 2;

    %% Boundary Conditions Panel

    % Create the panel summarizing the four boundary conditions.
    boundaryPanel = uipanel(upperLayout);

    boundaryPanel.Title = 'Boundary Conditions';
    boundaryPanel.FontWeight = 'bold';
    boundaryPanel.ForegroundColor = [40 91 98] / 255;
    boundaryPanel.BackgroundColor = [1 1 1];

    boundaryPanel.Layout.Row = 1;
    boundaryPanel.Layout.Column = 2;

    %% Boundary Conditions Layout

    % Arrange the boundary information in three columns:
    %   Column 1: Boundary side.
    %   Column 2: Boundary condition type.
    %   Column 3: Mathematical condition.
    boundaryLayout = uigridlayout(boundaryPanel, [5 3]);

    boundaryLayout.RowHeight = {25, 25, 25, 25, 25};
    boundaryLayout.ColumnWidth = {75, 85, '1x'};
    boundaryLayout.Padding = [10 5 10 5];
    boundaryLayout.RowSpacing = 2;
    boundaryLayout.ColumnSpacing = 5;

    %% Boundary Table Headers

    % Create the three column headers.
    sideHeader = uilabel(boundaryLayout);
    sideHeader.Text = 'Side';
    sideHeader.FontWeight = 'bold';
    sideHeader.Layout.Row = 1;
    sideHeader.Layout.Column = 1;

    typeHeader = uilabel(boundaryLayout);
    typeHeader.Text = 'Type';
    typeHeader.FontWeight = 'bold';
    typeHeader.Layout.Row = 1;
    typeHeader.Layout.Column = 2;

    functionHeader = uilabel(boundaryLayout);
    functionHeader.Text = 'Condition';
    functionHeader.FontWeight = 'bold';
    functionHeader.Layout.Row = 1;
    functionHeader.Layout.Column = 3;

    %% Boundary Condition Components

    % Define the four domain boundaries.
    sides = {'left', 'right', 'bottom', 'top'};

    % Store the handles of the labels displaying the boundary types
    % and their corresponding mathematical expressions.
    typeValues = gobjects(1, 4);
    functionValues = gobjects(1, 4);

    % Create one row of boundary information for each domain side.
    for k = 1:numel(sides)

        side = sides{k};
        row = k + 1;

        %% Side

        % Display the name of the current boundary.
        sideLabel = uilabel(boundaryLayout);

        sideLabel.Text = [upper(side(1)), side(2:end)];

        sideLabel.Layout.Row = row;
        sideLabel.Layout.Column = 1;

        %% Type

        % Create the label displaying the boundary condition type.
        typeValue = uilabel(boundaryLayout);

        typeValue.Text = '-';

        typeValue.Layout.Row = row;
        typeValue.Layout.Column = 2;

        typeValues(k) = typeValue;

        %% Function

        % Create the label displaying the mathematical condition.
        functionValue = uilabel(boundaryLayout);

        functionValue.Text = '-';

        functionValue.Layout.Row = row;
        functionValue.Layout.Column = 3;

        functionValues(k) = functionValue;

    end

    %% Governing Equation Panel

    % Create the panel displaying the governing Laplace equation.
    equationPanel = uipanel(overviewLayout);

    equationPanel.Title = 'Governing Equation';
    equationPanel.FontWeight = 'bold';
    equationPanel.ForegroundColor = [40 91 98] / 255;

    equationPanel.Layout.Row = 2;
    equationPanel.Layout.Column = 1;

    %% Governing Equation Layout

    equationLayout = uigridlayout(equationPanel, [1 1]);

    equationLayout.Padding = [5 5 5 5];

    %% Governing Equation Label

    % Display the mathematical equation defining the problem.
    equationLabel = uilabel(equationLayout);

    equationLabel.Text = 'Laplace Equation:  ∇^2 u(x,y) = 0';
    equationLabel.FontSize = 22;
    equationLabel.FontWeight = 'bold';
    equationLabel.FontColor = [40 91 98] / 255;
    equationLabel.HorizontalAlignment = 'center';
    equationLabel.VerticalAlignment = 'center';

    %% Load Configuration Data

    % Retrieve the problem configuration stored by the main application.
    if isstruct(fig.UserData) && isfield(fig.UserData, 'config')

        config = fig.UserData.config;

        %% Display Domain

        % Display the dimensions of the computational domain.
        xAxisValue.Text = sprintf('Lx = %g', config.Lx);
        yAxisValue.Text = sprintf('Ly = %g', config.Ly);

        %% Display Boundary Conditions

        % Populate the boundary condition table.
        for k = 1:numel(sides)

            side = sides{k};

            boundaryType = config.boundary.(side).type;
            boundaryFunction = config.boundary.(side).func;

            % Convert the function handle into its textual representation.
            expression = func2str(boundaryFunction);

            %% Remove Anonymous Function Wrapper

            % Determine the independent variable used by the boundary.
            if strcmp(side, 'left') || strcmp(side, 'right')

                variable = 'y';

            else

                variable = 'x';

            end

            % Remove the anonymous function declaration from the expression.
            prefix = ['@(', variable, ')'];

            if startsWith(expression, prefix)

                expression = strtrim(expression(length(prefix)+1:end));

            end

            %% Remove MATLAB Vectorization Dots

            % Display element-wise operators using conventional
            % mathematical notation.
            expression = strrep(expression, '.*', '*');
            expression = strrep(expression, './', '/');
            expression = strrep(expression, '.^', '^');

            %% Construct Mathematical Boundary Condition

            % Express each boundary condition using the appropriate
            % spatial coordinate and outward normal derivative.
            switch side

                case 'left'

                    if strcmp(boundaryType, 'Dirichlet')

                        equation = sprintf('u(0,y) = %s', expression);

                    else

                        equation = sprintf('-du/dx = %s', expression);

                    end

                case 'right'

                    if strcmp(boundaryType, 'Dirichlet')

                        equation = sprintf('u(Lx,y) = %s', expression);

                    else

                        equation = sprintf('du/dx = %s', expression);

                    end

                case 'bottom'

                    if strcmp(boundaryType, 'Dirichlet')

                        equation = sprintf('u(x,0) = %s', expression);

                    else

                        equation = sprintf('-du/dy = %s', expression);

                    end

                case 'top'

                    if strcmp(boundaryType, 'Dirichlet')

                        equation = sprintf('u(x,Ly) = %s', expression);

                    else

                        equation = sprintf('du/dy = %s', expression);

                    end

            end

            % Update the corresponding boundary information labels.
            typeValues(k).Text = boundaryType;
            functionValues(k).Text = equation;

        end

    end

    %% Execution Mode

    % Create the section summarizing the selected simulation configuration.
    executionPanel = uipanel(resultsLayout);

    executionPanel.Title = 'Execution Mode';
    executionPanel.FontSize = 14;
    executionPanel.FontWeight = 'bold';
    executionPanel.ForegroundColor = [40 91 98] / 255;
    executionPanel.BackgroundColor = [247 250 250] / 255;

    executionPanel.Layout.Row = 2;
    executionPanel.Layout.Column = 1;

    %% Execution Layout

    % Arrange the execution mode, grid resolution, and solver information
    % in three equally sized columns.
    executionLayout = uigridlayout(executionPanel, [2 3]);

    executionLayout.RowHeight = {25, '1x'};
    executionLayout.ColumnWidth = {'1x', '1x', '1x'};
    executionLayout.Padding = [15 10 15 10];
    executionLayout.ColumnSpacing = 15;

    %% Configuration Data

    % Retrieve the selected execution configuration.
    config = fig.UserData.config;

    %% Mode Header

    % Create the execution mode column header.
    modeHeader = uilabel(executionLayout);

    modeHeader.Text = 'Execution Mode';
    modeHeader.FontSize = 15;
    modeHeader.FontWeight = 'bold';
    modeHeader.HorizontalAlignment = 'center';

    modeHeader.Layout.Row = 1;
    modeHeader.Layout.Column = 1;

    %% Grid Header

    % Create the grid resolution column header.
    gridHeader = uilabel(executionLayout);

    gridHeader.Text = 'Grid Resolution';
    gridHeader.FontSize = 15;
    gridHeader.FontWeight = 'bold';
    gridHeader.HorizontalAlignment = 'center';

    gridHeader.Layout.Row = 1;
    gridHeader.Layout.Column = 2;

    %% Solver Header

    % Create the numerical solver column header.
    solverHeader = uilabel(executionLayout);

    solverHeader.Text = 'Solver';
    solverHeader.FontSize = 15;
    solverHeader.FontWeight = 'bold';
    solverHeader.HorizontalAlignment = 'center';

    solverHeader.Layout.Row = 1;
    solverHeader.Layout.Column = 3;

    %% Mode Value

    % Display the selected execution mode.
    modeValue = uilabel(executionLayout);

    modeValue.Text = config.mode;
    modeValue.FontSize = 14;
    modeValue.FontWeight = 'normal';
    modeValue.HorizontalAlignment = 'center';
    modeValue.VerticalAlignment = 'center';

    modeValue.Layout.Row = 2;
    modeValue.Layout.Column = 1;

    %% Grid Value

    % Create the label displaying the selected grid resolution.
    gridValue = uilabel(executionLayout);

    gridValue.FontSize = 14;
    gridValue.FontWeight = 'normal';
    gridValue.HorizontalAlignment = 'center';
    gridValue.VerticalAlignment = 'center';

    gridValue.Layout.Row = 2;
    gridValue.Layout.Column = 2;

    %% Solver Value

    % Create the label displaying the selected numerical solver.
    solverValue = uilabel(executionLayout);

    solverValue.FontSize = 14;
    solverValue.FontWeight = 'normal';
    solverValue.HorizontalAlignment = 'center';
    solverValue.VerticalAlignment = 'center';

    solverValue.Layout.Row = 2;
    solverValue.Layout.Column = 3;

    %% Display Execution Parameters

    % Display all predefined configurations in Preset mode.
    if strcmpi(config.mode, 'Preset')

        gridValue.Text = '10, 20, 40, 80, 160';

        solverValue.Text = 'All six solvers';

    else

        % Display the user-selected grid resolution and solver in Manual mode.
        gridValue.Text = sprintf('M = %d', config.M);

        solverValue.Text = config.solver;

    end

    %% Numerical Solution

    % Create the section displaying the computed numerical solution.
    solutionPanel = uipanel(resultsLayout);

    solutionPanel.Title = 'Numerical Solution';
    solutionPanel.FontSize = 14;
    solutionPanel.FontWeight = 'bold';
    solutionPanel.ForegroundColor = [40 91 98] / 255;
    solutionPanel.BackgroundColor = [247 250 250] / 255;

    solutionPanel.Layout.Row = 3;
    solutionPanel.Layout.Column = 1;

    %% Solution Layout

    % Arrange the three-dimensional and two-dimensional visualizations
    % side by side.
    solutionLayout = uigridlayout(solutionPanel, [1 2]);

    solutionLayout.RowHeight = {'1x'};
    solutionLayout.ColumnWidth = {'1x', '1x'};
    solutionLayout.Padding = [15 15 15 15];
    solutionLayout.ColumnSpacing = 20;

    %% 3D Solution Axes

    % Create the axes used to display the three-dimensional solution.
    axes3D = uiaxes(solutionLayout);

    axes3D.Layout.Row = 1;
    axes3D.Layout.Column = 1;

    title(axes3D, '3D Solution');

    axes3D.Color = [1 1 1];
    axes3D.XColor = [38 52 69] / 255;
    axes3D.YColor = [38 52 69] / 255;
    axes3D.ZColor = [38 52 69] / 255;

    xlabel(axes3D, 'x');
    ylabel(axes3D, 'y');
    zlabel(axes3D, 'u(x,y)');

    grid(axes3D, 'on');
    view(axes3D, 3);

    %% 2D Solution Axes

    % Create the axes used to display the two-dimensional solution.
    axes2D = uiaxes(solutionLayout);

    axes2D.Layout.Row = 1;
    axes2D.Layout.Column = 2;

    title(axes2D, '2D Solution');

    axes2D.Color = [1 1 1];
    axes2D.XColor = [38 52 69] / 255;
    axes2D.YColor = [38 52 69] / 255;

    xlabel(axes2D, 'x');
    ylabel(axes2D, 'y');

    axis(axes2D, 'equal');

    %% Grid Convergence

    % Create the section displaying the grid convergence analysis.
    convergencePanel = uipanel(resultsLayout);

    convergencePanel.Title = 'Grid Convergence';
    convergencePanel.FontSize = 14;
    convergencePanel.FontWeight = 'bold';
    convergencePanel.ForegroundColor = [40 91 98] / 255;
    convergencePanel.BackgroundColor = [247 250 250] / 255;

    convergencePanel.Layout.Row = 4;
    convergencePanel.Layout.Column = 1;

    %% Convergence Layout

    % Retrieve the selected execution mode.
    config = fig.UserData.config;

    if strcmpi(config.mode, 'Preset')

        % In Preset mode, display the convergence analysis using
        % two axes arranged side by side.
        convergenceLayout = uigridlayout(convergencePanel, [1 2]);

        convergenceLayout.Padding = [10 10 10 10];
        convergenceLayout.ColumnWidth = {'1x', '1x'};
        convergenceLayout.ColumnSpacing = 15;

        %% Absolute and Relative Differences

        % Create the axes for the grid solution difference metrics.
        convergenceAxes1 = uiaxes(convergenceLayout);

        convergenceAxes1.Layout.Row = 1;
        convergenceAxes1.Layout.Column = 1;

        %% Observed Convergence Order

        % Create the axes for the observed convergence order.
        convergenceAxes2 = uiaxes(convergenceLayout);

        convergenceAxes2.Layout.Row = 1;
        convergenceAxes2.Layout.Column = 2;

    else

        %% Manual Mode Information

        % Explain why grid convergence analysis is unavailable
        % when only one grid resolution is selected.
        convergenceLayout = uigridlayout(convergencePanel, [1 1]);

        convergenceLayout.Padding = [10 10 10 10];

        manualInfo = uilabel(convergenceLayout);

        manualInfo.Text = ...
            'Grid convergence analysis is not available in Manual mode.';

        manualInfo.FontSize = 14;
        manualInfo.HorizontalAlignment = 'center';
        manualInfo.VerticalAlignment = 'center';
        manualInfo.WordWrap = 'on';

        manualInfo.Layout.Row = 1;
        manualInfo.Layout.Column = 1;

    end

    %% Residual Analysis

    % Create the section displaying the residual metrics of the
    % selected numerical solution.
    residualPanel = uipanel(resultsLayout);

    residualPanel.Title = 'Residual Analysis';
    residualPanel.FontSize = 14;
    residualPanel.FontWeight = 'bold';
    residualPanel.ForegroundColor = [40 91 98] / 255;
    residualPanel.BackgroundColor = [247 250 250] / 255;

    residualPanel.Layout.Row = 5;
    residualPanel.Layout.Column = 1;

    %% Residual Layout

    % Arrange the three residual metrics in separate columns.
    residualLayout = uigridlayout(residualPanel, [2 3]);

    residualLayout.RowHeight = {35, '1x'};
    residualLayout.ColumnWidth = {'1x', '1x', '1x'};
    residualLayout.Padding = [15 15 15 15];
    residualLayout.ColumnSpacing = 15;

    %% Absolute Residual

    % Create the heading and value label for the absolute residual.
    absoluteHeader = uilabel(residualLayout);

    absoluteHeader.Text = 'Absolute Residual';
    absoluteHeader.FontWeight = 'bold';
    absoluteHeader.FontSize = 14;
    absoluteHeader.HorizontalAlignment = 'center';

    absoluteHeader.Layout.Row = 1;
    absoluteHeader.Layout.Column = 1;

    absoluteValue = uilabel(residualLayout);

    absoluteValue.Text = '-';
    absoluteValue.FontSize = 14;
    absoluteValue.FontWeight = 'normal';
    absoluteValue.HorizontalAlignment = 'center';
    absoluteValue.VerticalAlignment = 'center';

    absoluteValue.Layout.Row = 2;
    absoluteValue.Layout.Column = 1;

    %% Relative Residual

    % Create the heading and value label for the relative residual.
    relativeHeader = uilabel(residualLayout);

    relativeHeader.Text = 'Relative Residual';
    relativeHeader.FontWeight = 'bold';
    relativeHeader.FontSize = 14;
    relativeHeader.HorizontalAlignment = 'center';

    relativeHeader.Layout.Row = 1;
    relativeHeader.Layout.Column = 2;

    relativeValue = uilabel(residualLayout);

    relativeValue.Text = '-';
    relativeValue.FontSize = 14;
    relativeValue.FontWeight = 'normal';
    relativeValue.HorizontalAlignment = 'center';
    relativeValue.VerticalAlignment = 'center';

    relativeValue.Layout.Row = 2;
    relativeValue.Layout.Column = 2;

    %% Maximum Residual

    % Create the heading and value label for the maximum residual.
    maximumHeader = uilabel(residualLayout);

    maximumHeader.Text = 'Maximum Residual';
    maximumHeader.FontWeight = 'bold';
    maximumHeader.FontSize = 14;
    maximumHeader.HorizontalAlignment = 'center';

    maximumHeader.Layout.Row = 1;
    maximumHeader.Layout.Column = 3;

    maximumValue = uilabel(residualLayout);

    maximumValue.Text = '-';
    maximumValue.FontSize = 14;
    maximumValue.FontWeight = 'normal';
    maximumValue.HorizontalAlignment = 'center';
    maximumValue.VerticalAlignment = 'center';

    maximumValue.Layout.Row = 2;
    maximumValue.Layout.Column = 3;

    %% Computational Performance

    % Create the section displaying the computational time measurements.
    performancePanel = uipanel(resultsLayout);

    performancePanel.Title = 'Computational Performance';
    performancePanel.FontSize = 14;
    performancePanel.FontWeight = 'bold';
    performancePanel.ForegroundColor = [40 91 98] / 255;
    performancePanel.BackgroundColor = [247 250 250] / 255;

    performancePanel.Layout.Row = 6;
    performancePanel.Layout.Column = 1;

    %% Performance Layout

    % Arrange the assembly, solver, and total execution times
    % in three equally sized columns.
    performanceLayout = uigridlayout(performancePanel, [3 3]);

    performanceLayout.RowHeight = {30, '1x', 20};
    performanceLayout.ColumnWidth = {'1x', '1x', '1x'};
    performanceLayout.Padding = [15 15 15 15];
    performanceLayout.ColumnSpacing = 15;

    %% Assembly Time

    % Create the heading and value label for system assembly time.
    assemblyHeader = uilabel(performanceLayout);

    assemblyHeader.Text = 'Assembly Time';
    assemblyHeader.FontWeight = 'bold';
    assemblyHeader.FontSize = 14;
    assemblyHeader.HorizontalAlignment = 'center';

    assemblyHeader.Layout.Row = 1;
    assemblyHeader.Layout.Column = 1;

    assemblyValue = uilabel(performanceLayout);

    assemblyValue.Text = '-';
    assemblyValue.FontSize = 14;
    assemblyValue.FontWeight = 'normal';
    assemblyValue.HorizontalAlignment = 'center';
    assemblyValue.VerticalAlignment = 'center';

    assemblyValue.Layout.Row = 2;
    assemblyValue.Layout.Column = 1;

    assemblyUnit = uilabel(performanceLayout);

    assemblyUnit.Text = 'seconds';
    assemblyUnit.FontSize = 12;
    assemblyUnit.FontColor = [0.4 0.4 0.4];
    assemblyUnit.HorizontalAlignment = 'center';

    assemblyUnit.Layout.Row = 3;
    assemblyUnit.Layout.Column = 1;

    %% Solver Time

    % Create the heading and value label for linear system solution time.
    solverTimeHeader = uilabel(performanceLayout);

    solverTimeHeader.Text = 'Solver Time';
    solverTimeHeader.FontWeight = 'bold';
    solverTimeHeader.FontSize = 14;
    solverTimeHeader.HorizontalAlignment = 'center';

    solverTimeHeader.Layout.Row = 1;
    solverTimeHeader.Layout.Column = 2;

    solverTimeValue = uilabel(performanceLayout);

    solverTimeValue.Text = '-';
    solverTimeValue.FontSize = 14;
    solverTimeValue.FontWeight = 'normal';
    solverTimeValue.HorizontalAlignment = 'center';
    solverTimeValue.VerticalAlignment = 'center';

    solverTimeValue.Layout.Row = 2;
    solverTimeValue.Layout.Column = 2;

    solverTimeUnit = uilabel(performanceLayout);

    solverTimeUnit.Text = 'seconds';
    solverTimeUnit.FontSize = 12;
    solverTimeUnit.FontColor = [0.4 0.4 0.4];
    solverTimeUnit.HorizontalAlignment = 'center';

    solverTimeUnit.Layout.Row = 3;
    solverTimeUnit.Layout.Column = 2;

    %% Total Time

    % Create the heading and value label for total computational time.
    totalHeader = uilabel(performanceLayout);

    totalHeader.Text = 'Total Time';
    totalHeader.FontWeight = 'bold';
    totalHeader.FontSize = 14;
    totalHeader.HorizontalAlignment = 'center';

    totalHeader.Layout.Row = 1;
    totalHeader.Layout.Column = 3;

    totalValue = uilabel(performanceLayout);

    totalValue.Text = '-';
    totalValue.FontSize = 14;
    totalValue.FontWeight = 'normal';
    totalValue.HorizontalAlignment = 'center';
    totalValue.VerticalAlignment = 'center';

    totalValue.Layout.Row = 2;
    totalValue.Layout.Column = 3;

    totalUnit = uilabel(performanceLayout);

    totalUnit.Text = 'seconds';
    totalUnit.FontSize = 12;
    totalUnit.FontColor = [0.4 0.4 0.4];
    totalUnit.HorizontalAlignment = 'center';

    totalUnit.Layout.Row = 3;
    totalUnit.Layout.Column = 3;

    %% Solver Comparison

    % Create the section displaying the comparison of numerical solvers.
    comparisonPanel = uipanel(resultsLayout);

    comparisonPanel.Title = 'Solver Comparison';
    comparisonPanel.FontSize = 14;
    comparisonPanel.FontWeight = 'bold';
    comparisonPanel.ForegroundColor = [40 91 98] / 255;
    comparisonPanel.BackgroundColor = [247 250 250] / 255;

    comparisonPanel.Layout.Row = 7;
    comparisonPanel.Layout.Column = 1;

    %% Comparison Layout

    % Create the layout containing the solver comparison table
    % or the corresponding Manual mode information.
    comparisonLayout = uigridlayout(comparisonPanel, [1 1]);

    comparisonLayout.Padding = [15 15 15 15];
    comparisonLayout.ColumnWidth = {'1x'};
    comparisonLayout.RowHeight = {'1x'};

    %% Configuration Data

    % Retrieve the selected execution mode.
    config = fig.UserData.config;

    %% Preset Mode

    if strcmpi(config.mode, 'Preset')

        %% Load Simulation Results

        % Retrieve all simulation runs from the main application.
        results = fig.UserData.results;

        numberOfRuns = numel(results.runs);

        %% Initialize Table Data

        % Each row represents one grid resolution and solver combination.
        % The eight columns contain the grid, solver, execution metrics,
        % and convergence status.
        tableData = cell(numberOfRuns, 8);

        %% Populate Table Data

        for k = 1:numberOfRuns

            run = results.runs(k);

            %% Grid Resolution

            % Store the grid resolution.
            tableData{k,1} = sprintf('%d', run.M);

            %% Solver Name

            % Convert the internal solver identifier into a readable name.
            switch lower(run.method)

                case 'backslash'
                    solverName = 'Backslash';

                case 'gaussian'
                    solverName = 'Gaussian';

                case 'lu'
                    solverName = 'LU';

                case 'jacobi'
                    solverName = 'Jacobi';

                case 'gauss-seidel'
                    solverName = 'Gauss-Seidel';

                case 'sor'
                    solverName = 'SOR';

            end

            tableData{k,2} = solverName;

            %% Solver Time

            % Store the execution time of the selected solver.
            tableData{k,3} = sprintf('%.4f', ...
                run.performance.solver_time);

            %% Iterations

            % Display a dash for direct solvers that do not report
            % an iterative solver iteration count.
            if isnan(run.iterations)

                tableData{k,4} = '-';

            else

                tableData{k,4} = sprintf('%d', ...
                    run.iterations);

            end

            %% Residual Values

            % Store the absolute, relative, and maximum residual metrics.
            tableData{k,5} = sprintf('%.4e', ...
                run.residual.absolute);

            tableData{k,6} = sprintf('%.4e', ...
                run.residual.relative);

            tableData{k,7} = sprintf('%.4e', ...
                run.residual.maximum);

            %% Convergence Status

            % Indicate whether the iterative solver achieved convergence.
            if run.converged

                tableData{k,8} = 'Converged';

            else

                tableData{k,8} = 'Not converged';

            end

        end

        %% Comparison Table

        % Create the table containing the results of all simulations.
        comparisonTable = uitable(comparisonLayout);

        comparisonTable.Layout.Row = 1;
        comparisonTable.Layout.Column = 1;

        comparisonTable.ColumnName = { ...
            'Grid (M)', ...
            'Solver', ...
            'Solver Time (s)', ...
            'Iterations', ...
            'Absolute Residual', ...
            'Relative Residual', ...
            'Maximum Residual', ...
            'Status'};

        comparisonTable.RowName = {};

        comparisonTable.Data = tableData;
        comparisonTable.BackgroundColor = [255 255 255; 239 244 243] / 255;
        comparisonTable.ForegroundColor = [0 0 0];
        comparisonTable.FontSize = 12;

        drawnow;

    else

        %% Manual Mode Information

        % Explain why the complete solver comparison is unavailable
        % when only one solver and one grid resolution are selected.
        manualInfo = uilabel(comparisonLayout);

        manualInfo.Text = ...
            'Solver comparison is not available in Manual mode.';

        manualInfo.FontSize = 14;
        manualInfo.HorizontalAlignment = 'center';
        manualInfo.VerticalAlignment = 'center';
        manualInfo.WordWrap = 'on';

        manualInfo.Layout.Row = 1;
        manualInfo.Layout.Column = 1;

    end

    %% Footer

    % Create the application footer with the developer attribution.
    footer = uibutton(mainLayout, 'push');

    footer.Text = 'Developed by Nikolaos Th. Papadopoulos';
    footer.FontSize = 14;
    footer.FontColor = [102 119 128] / 255;
    footer.BackgroundColor = [234 240 242] / 255;
    footer.FontWeight = 'normal';

    footer.Layout.Row = 3;
    footer.Layout.Column = 1;

    % Open the developer's GitHub profile in the default browser.
    footer.ButtonPushedFcn = ...
        @(src,event) web('https://github.com/nthpap','-browser');

    %% Load Simulation Results

    % Retrieve the complete simulation results and the selected run.
    results = fig.UserData.results;
    selected = results.selected;

    %% Display Grid Convergence

    % Generate the convergence plots only in Preset mode.
    if strcmpi(config.mode, 'Preset')

        plot_grid_convergence( ...
            convergenceAxes1, ...
            convergenceAxes2, ...
            results.grid_convergence);

    end

    %% Display Numerical Solution

    % Generate the three-dimensional and two-dimensional
    % visualizations of the selected numerical solution.
    plot_solution_3d(axes3D, selected.grid, selected.U);
    plot_solution_2d(axes2D, selected.grid, selected.U);

    %% Update Residual Analysis

    % Display the residual metrics of the selected simulation.
    absoluteValue.Text = sprintf('%.4e', ...
        selected.residual.absolute);

    relativeValue.Text = sprintf('%.4e', ...
        selected.residual.relative);

    maximumValue.Text = sprintf('%.4e', ...
        selected.residual.maximum);

    %% Update Computational Performance

    % Display the assembly, solver, and total execution times.
    assemblyValue.Text = sprintf('%.4f', ...
        selected.performance.assembly_time);

    solverTimeValue.Text = sprintf('%.4f', ...
        selected.performance.solver_time);

    totalValue.Text = sprintf('%.4f', ...
        selected.performance.total_time);

    %% Return Components

    % Collect the main interface handles in a structure.
    components = struct();

    components.mainLayout = mainLayout;
    components.header = header;
    components.contentPanel = contentPanel;
    components.resultsLayout = resultsLayout;

    components.overviewPanel = overviewPanel;
    components.executionPanel = executionPanel;
    components.solutionPanel = solutionPanel;
    components.convergencePanel = convergencePanel;
    components.residualPanel = residualPanel;
    components.performancePanel = performancePanel;
    components.comparisonPanel = comparisonPanel;

    components.footer = footer;

end


%% Resize Results Content

function resize_results_content(scrollPanel, innerPanel)


    %% Determine Available Dimensions

    % Retrieve the available width of the scrollable container.
    contentWidth = max(scrollPanel.Position(3), 100);

    % Preserve the current height of the results content.
    contentHeight = innerPanel.Position(4);

    %% Update Inner Panel Dimensions

    % Adjust the inner panel to match the available width.
    innerPanel.Position = ...
        [0 0 contentWidth contentHeight];

end