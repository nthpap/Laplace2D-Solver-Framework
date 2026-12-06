%% ========================================================================
% FILE: create_results_screen.m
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


function components = create_results_screen(fig)

    %% Clear Existing Components

    delete(fig.Children);

    %% Main Layout

    mainLayout = uigridlayout(fig, [3 1]);
    mainLayout.RowHeight = {65, '1x', 45};
    mainLayout.ColumnWidth = {'1x'};
    mainLayout.Padding = [25 15 25 15];
    mainLayout.RowSpacing = 10;

    %% Header

    header = uilabel(mainLayout);
    header.Text = 'Numerical Results';
    header.FontSize = 22;
    header.FontWeight = 'bold';
    header.HorizontalAlignment = 'center';
    header.VerticalAlignment = 'center';
    header.Layout.Row = 1;
    header.Layout.Column = 1;


    %% Results Content Panel

    contentPanel = uipanel(mainLayout);
    contentPanel.Title = 'Numerical Results';
    contentPanel.FontSize = 16;
    contentPanel.FontWeight = 'bold';
    contentPanel.Layout.Row = 2;
    contentPanel.Layout.Column = 1;

    %% Content Layout

    contentLayout = uigridlayout(contentPanel, [1 1]);
    contentLayout.Padding = [5 5 5 5];

    %% Scrollable Panel

    scrollPanel = uipanel(contentLayout);
    scrollPanel.BorderType = 'none';
    scrollPanel.Scrollable = 'on';
    scrollPanel.AutoResizeChildren = 'off';
    scrollPanel.Layout.Row = 1;
    scrollPanel.Layout.Column = 1;

    %% Inner Content Panel

    innerPanel = uipanel(scrollPanel);
    innerPanel.BorderType = 'none';
    innerPanel.Position = [0 0 1000 1940];

    %% Results Layout

    resultsLayout = uigridlayout(innerPanel, [7 1]);
    resultsLayout.RowHeight = ...
        {320, 120, 520, 350, 250, 250, 300};
    resultsLayout.ColumnWidth = {'1x'};
    resultsLayout.Padding = [15 15 15 15];
    resultsLayout.RowSpacing = 15;

    %% Adjust Content Width When Window Resizes

    scrollPanel.SizeChangedFcn = ...
        @(src,event) resize_results_content(src, innerPanel);


    %% Problem Overview

    overviewPanel = uipanel(resultsLayout);
    overviewPanel.Title = 'Problem Overview';
    overviewPanel.FontSize = 14;
    overviewPanel.FontWeight = 'bold';
    overviewPanel.Layout.Row = 1;
    overviewPanel.Layout.Column = 1;

    %% Overview Main Layout

    overviewLayout = uigridlayout(overviewPanel, [2 1]);
    overviewLayout.RowHeight = {180, 75};
    overviewLayout.ColumnWidth = {'1x'};
    overviewLayout.Padding = [10 10 10 10];
    overviewLayout.RowSpacing = 10;

    %% Upper Section Layout

    upperLayout = uigridlayout(overviewLayout, [1 2]);
    upperLayout.ColumnWidth = {180, '1x'};
    upperLayout.RowHeight = {'1x'};
    upperLayout.ColumnSpacing = 10;
    upperLayout.Padding = [0 0 0 0];
    upperLayout.Layout.Row = 1;
    upperLayout.Layout.Column = 1;

    %% Domain Panel

    domainPanel = uipanel(upperLayout);
    domainPanel.Title = 'Domain';
    domainPanel.FontWeight = 'bold';
    domainPanel.Layout.Row = 1;
    domainPanel.Layout.Column = 1;

    domainLayout = uigridlayout(domainPanel, [2 2]);
    domainLayout.RowHeight = {'1x', '1x'};
    domainLayout.ColumnWidth = {65, '1x'};
    domainLayout.Padding = [10 10 10 10];
    domainLayout.RowSpacing = 5;

    %% X-Axis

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

    boundaryPanel = uipanel(upperLayout);
    boundaryPanel.Title = 'Boundary Conditions';
    boundaryPanel.FontWeight = 'bold';
    boundaryPanel.Layout.Row = 1;
    boundaryPanel.Layout.Column = 2;

    boundaryLayout = uigridlayout(boundaryPanel, [5 3]);
    boundaryLayout.RowHeight = {25, 25, 25, 25, 25};
    boundaryLayout.ColumnWidth = {75, 85, '1x'};
    boundaryLayout.Padding = [10 5 10 5];
    boundaryLayout.RowSpacing = 2;
    boundaryLayout.ColumnSpacing = 5;

    %% Boundary Table Headers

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

    sides = {'left', 'right', 'bottom', 'top'};

    typeValues = gobjects(1, 4);
    functionValues = gobjects(1, 4);

    for k = 1:numel(sides)

        side = sides{k};
        row = k + 1;

        %% Side

        sideLabel = uilabel(boundaryLayout);
        sideLabel.Text = [upper(side(1)), side(2:end)];
        sideLabel.Layout.Row = row;
        sideLabel.Layout.Column = 1;

        %% Type

        typeValue = uilabel(boundaryLayout);
        typeValue.Text = '-';
        typeValue.Layout.Row = row;
        typeValue.Layout.Column = 2;

        typeValues(k) = typeValue;

        %% Function

        functionValue = uilabel(boundaryLayout);
        functionValue.Text = '-';
        functionValue.Layout.Row = row;
        functionValue.Layout.Column = 3;

        functionValues(k) = functionValue;

    end

    %% Governing Equation Panel

    equationPanel = uipanel(overviewLayout);
    equationPanel.Title = 'Governing Equation';
    equationPanel.FontWeight = 'bold';
    equationPanel.Layout.Row = 2;
    equationPanel.Layout.Column = 1;

    equationLayout = uigridlayout(equationPanel, [1 1]);
    equationLayout.Padding = [5 5 5 5];

    equationLabel = uilabel(equationLayout);
    equationLabel.Text = 'Laplace Equation:  ∇^2 u(x,y) = 0';
    equationLabel.FontSize = 22;
    equationLabel.FontWeight = 'bold';
    equationLabel.HorizontalAlignment = 'center';
    equationLabel.VerticalAlignment = 'center';

    %% Load Configuration Data

    if isstruct(fig.UserData) && isfield(fig.UserData, 'config')

        config = fig.UserData.config;

        %% Display Domain

        xAxisValue.Text = sprintf('Lx = %g', config.Lx);
        yAxisValue.Text = sprintf('Ly = %g', config.Ly);

        %% Display Boundary Conditions

        for k = 1:numel(sides)

            side = sides{k};

            boundaryType = config.boundary.(side).type;
            boundaryFunction = config.boundary.(side).func;

            expression = func2str(boundaryFunction);

            %% Remove Anonymous Function Wrapper

            if strcmp(side, 'left') || strcmp(side, 'right')
                variable = 'y';
            else
                variable = 'x';
            end

            prefix = ['@(', variable, ')'];

            if startsWith(expression, prefix)
                expression = strtrim(expression(length(prefix)+1:end));
            end

            %% Remove MATLAB Vectorization Dots

            expression = strrep(expression, '.*', '*');
            expression = strrep(expression, './', '/');
            expression = strrep(expression, '.^', '^');

            %% Construct Mathematical Condition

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

            typeValues(k).Text = boundaryType;
            functionValues(k).Text = equation;

        end

    end


    %% Execution Mode

    executionPanel = uipanel(resultsLayout);
    executionPanel.Title = 'Execution Mode';
    executionPanel.FontSize = 14;
    executionPanel.FontWeight = 'bold';
    executionPanel.Layout.Row = 2;
    executionPanel.Layout.Column = 1;

    %% Execution Layout

    executionLayout = uigridlayout(executionPanel, [2 3]);
    executionLayout.RowHeight = {25, '1x'};
    executionLayout.ColumnWidth = {'1x', '1x', '1x'};
    executionLayout.Padding = [15 10 15 10];
    executionLayout.ColumnSpacing = 15;

    %% Configuration Data

    config = fig.UserData.config;

    %% Mode Header

    modeHeader = uilabel(executionLayout);
    modeHeader.Text = 'Execution Mode';
    modeHeader.FontWeight = 'bold';
    modeHeader.HorizontalAlignment = 'center';
    modeHeader.Layout.Row = 1;
    modeHeader.Layout.Column = 1;

    %% Grid Header

    gridHeader = uilabel(executionLayout);
    gridHeader.Text = 'Grid Resolution';
    gridHeader.FontWeight = 'bold';
    gridHeader.HorizontalAlignment = 'center';
    gridHeader.Layout.Row = 1;
    gridHeader.Layout.Column = 2;

    %% Solver Header

    solverHeader = uilabel(executionLayout);
    solverHeader.Text = 'Solver';
    solverHeader.FontWeight = 'bold';
    solverHeader.HorizontalAlignment = 'center';
    solverHeader.Layout.Row = 1;
    solverHeader.Layout.Column = 3;

    %% Mode Value

    modeValue = uilabel(executionLayout);
    modeValue.Text = config.mode;
    modeValue.FontSize = 16;
    modeValue.FontWeight = 'normal';
    modeValue.HorizontalAlignment = 'center';
    modeValue.VerticalAlignment = 'center';
    modeValue.Layout.Row = 2;
    modeValue.Layout.Column = 1;

    %% Grid Value

    gridValue = uilabel(executionLayout);
    gridValue.FontSize = 14;
    gridValue.HorizontalAlignment = 'center';
    gridValue.VerticalAlignment = 'center';
    gridValue.Layout.Row = 2;
    gridValue.Layout.Column = 2;

    %% Solver Value

    solverValue = uilabel(executionLayout);
    solverValue.FontSize = 14;
    solverValue.HorizontalAlignment = 'center';
    solverValue.VerticalAlignment = 'center';
    solverValue.Layout.Row = 2;
    solverValue.Layout.Column = 3;

    %% Display Execution Parameters

    if strcmpi(config.mode, 'Preset')

        gridValue.Text = '10, 20, 40, 80, 160';

        solverValue.Text = ...
            'All six solvers';

    else

        gridValue.Text = sprintf('M = %d', config.M);

        solverValue.Text = config.solver;

    end



    %% Numerical Solution

    solutionPanel = uipanel(resultsLayout);
    solutionPanel.Title = 'Numerical Solution';
    solutionPanel.FontSize = 14;
    solutionPanel.FontWeight = 'bold';
    solutionPanel.Layout.Row = 3;
    solutionPanel.Layout.Column = 1;

    %% Solution Layout

    solutionLayout = uigridlayout(solutionPanel, [1 2]);
    solutionLayout.RowHeight = {'1x'};
    solutionLayout.ColumnWidth = {'1x', '1x'};
    solutionLayout.Padding = [15 15 15 15];
    solutionLayout.ColumnSpacing = 20;

    %% 3D Solution Axes

    axes3D = uiaxes(solutionLayout);
    axes3D.Layout.Row = 1;
    axes3D.Layout.Column = 1;

    title(axes3D, '3D Solution');
    xlabel(axes3D, 'x');
    ylabel(axes3D, 'y');
    zlabel(axes3D, 'u(x,y)');

    grid(axes3D, 'on');
    view(axes3D, 3);

    %% 2D Solution Axes

    axes2D = uiaxes(solutionLayout);
    axes2D.Layout.Row = 1;
    axes2D.Layout.Column = 2;

    title(axes2D, '2D Solution');
    xlabel(axes2D, 'x');
    ylabel(axes2D, 'y');

    axis(axes2D, 'equal');


    %% Grid Convergence

    convergencePanel = uipanel(resultsLayout);
    convergencePanel.Title = 'Grid Convergence';
    convergencePanel.FontSize = 14;
    convergencePanel.FontWeight = 'bold';
    convergencePanel.Layout.Row = 4;
    convergencePanel.Layout.Column = 1;

    %% Convergence Layout

    convergenceLayout = uigridlayout(convergencePanel, [1 1]);
    convergenceLayout.Padding = [10 10 10 10];

    %% Configuration Data

    config = fig.UserData.config;

    %% Preset Mode

    if strcmpi(config.mode, 'Preset')

        %% Convergence Axes

        convergenceAxes = uiaxes(convergenceLayout);

        convergenceAxes.Layout.Row = 1;
        convergenceAxes.Layout.Column = 1;

        title(convergenceAxes, 'Grid Convergence');
        xlabel(convergenceAxes, 'Grid Resolution (M)');
        ylabel(convergenceAxes, 'Difference Between Successive Grids');

        grid(convergenceAxes, 'on');

    else

        %% Manual Mode Information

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

    residualPanel = uipanel(resultsLayout);
    residualPanel.Title = 'Residual Analysis';
    residualPanel.FontSize = 14;
    residualPanel.FontWeight = 'bold';
    residualPanel.Layout.Row = 5;
    residualPanel.Layout.Column = 1;

    %% Computational Performance

    performancePanel = uipanel(resultsLayout);
    performancePanel.Title = 'Computational Performance';
    performancePanel.FontSize = 14;
    performancePanel.FontWeight = 'bold';
    performancePanel.Layout.Row = 6;
    performancePanel.Layout.Column = 1;

    %% Solver Comparison

    comparisonPanel = uipanel(resultsLayout);
    comparisonPanel.Title = 'Solver Comparison';
    comparisonPanel.FontSize = 14;
    comparisonPanel.FontWeight = 'bold';
    comparisonPanel.Layout.Row = 7;
    comparisonPanel.Layout.Column = 1;

    %% Footer

    footer = uibutton(mainLayout, 'push');
    footer.Text = 'Developed by Nikolaos Th. Papadopoulos';
    footer.FontSize = 14;
    footer.FontColor = [0 0 0];
    footer.BackgroundColor = [0.94 0.96 0.96];
    footer.FontWeight = 'normal';
    footer.Layout.Row = 3;
    footer.Layout.Column = 1;
    footer.ButtonPushedFcn = ...
        @(src,event) web('https://github.com/nthpap','-browser');

    %% Return Components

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


function resize_results_content(scrollPanel, innerPanel)

contentWidth = max(scrollPanel.Position(3), 100);

innerPanel.Position = [0 0 contentWidth 1940];

end
