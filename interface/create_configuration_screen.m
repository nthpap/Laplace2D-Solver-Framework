%% ========================================================================
% FILE: create_configuration_screen.m
% 
% DESCRIPTION:
%
% Creates the configuration screen of the Laplace2D Solver Framework.
%
% The screen allows the user to define:
%   1. The dimensions of the computational domain.
%   2. The boundary condition types and their mathematical expressions.
%   3. The execution mode (Preset or Manual).
%   4. The grid resolution and numerical solver in Manual mode.
%
% The function also initializes the navigation button, application
% footer, and callback responsible for enabling or disabling the
% Manual mode configuration options.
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

function components = create_configuration_screen(fig)

  %% Clear Existing Components

    % Remove previously created components from the main application window.
    delete(fig.Children);

    %% Main Layout

    % Create the main three-row layout:
    %   Row 1: Application header.
    %   Row 2: Main configuration content.
    %   Row 3: Application footer.
    mainLayout = uigridlayout(fig, [3 1]);

    mainLayout.RowHeight = {65, '1x', 45};
    mainLayout.ColumnWidth = {'1x'};

    mainLayout.Padding = [25 15 25 15];
    mainLayout.RowSpacing = 10;
    mainLayout.BackgroundColor = [234 240 242] / 255;

    %% Header

    % Create the application title.
    header = uilabel(mainLayout);

    header.Text = 'Laplace2D Solver Framework';
    header.FontSize = 22;
    header.FontWeight = 'bold';
    header.HorizontalAlignment = 'center';
    header.VerticalAlignment = 'center';
    header.BackgroundColor = [27 43 58] / 255;
    header.FontColor = [1 1 1];

    header.Layout.Row = 1;
    header.Layout.Column = 1;

    %% Main Content Area

    % Create the panel containing the problem configuration controls.
    contentPanel = uipanel(mainLayout);

    contentPanel.Title = 'Problem Configuration';
    contentPanel.FontSize = 16;
    contentPanel.FontWeight = 'bold';
    contentPanel.ForegroundColor = [40 91 98] / 255;
    contentPanel.BackgroundColor = [1 1 1];

    contentPanel.Layout.Row = 2;
    contentPanel.Layout.Column = 1;

    %% Content Layout

    % Divide the configuration content into four sections:
    %   Row 1: Problem definition.
    %   Row 2: Boundary conditions.
    %   Row 3: Solution mode.
    %   Row 4: Navigation button.
    contentLayout = uigridlayout(contentPanel, [4 1]);

    contentLayout.RowHeight = {'fit', 'fit', 220, 30};
    contentLayout.ColumnWidth = {'1x'};

    contentLayout.Padding = [20 15 20 15];
    contentLayout.RowSpacing = 15;
    contentLayout.BackgroundColor = [1 1 1];

    %% Problem Definition Panel

    % Create the panel for the computational domain dimensions.
    problemPanel = uipanel(contentLayout);

    problemPanel.Title = 'Problem Definition';
    problemPanel.FontSize = 14;
    problemPanel.FontWeight = 'bold';
    problemPanel.ForegroundColor = [40 91 98] / 255;
    problemPanel.BackgroundColor = [247 250 250] / 255;

    problemPanel.Layout.Row = 1;
    problemPanel.Layout.Column = 1;

    %% Problem Definition Layout

    % Arrange the domain dimension labels and input fields in two columns.
    problemLayout = uigridlayout(problemPanel, [2 2]);

    problemLayout.RowHeight = {35, 35};
    problemLayout.ColumnWidth = {170, 110};

    problemLayout.Padding = [15 10 15 10];
    problemLayout.ColumnSpacing = 10;
    problemLayout.RowSpacing = 5;

    %% Domain Length Lx Input

    % Create the label for the domain length along the x-axis.
    lxLabel = uilabel(problemLayout);

    lxLabel.Text = 'Domain Length (Lx):';
    lxLabel.FontWeight = 'bold';
    lxLabel.FontSize = 12;
    lxLabel.HorizontalAlignment = 'left';

    lxLabel.Layout.Row = 1;
    lxLabel.Layout.Column = 1;

    % Create the numerical input field for Lx.
    lxField = uieditfield(problemLayout, 'numeric');

    lxField.Value = 1;
    lxField.Limits = [0 Inf];

    lxField.Layout.Row = 1;
    lxField.Layout.Column = 2;

    %% Domain Length Ly Input

    % Create the label for the domain length along the y-axis.
    lyLabel = uilabel(problemLayout);

    lyLabel.Text = 'Domain Length (Ly):';
    lyLabel.FontWeight = 'bold';
    lyLabel.FontSize = 12;
    lyLabel.HorizontalAlignment = 'left';

    lyLabel.Layout.Row = 2;
    lyLabel.Layout.Column = 1;

    % Create the numerical input field for Ly.
    lyField = uieditfield(problemLayout, 'numeric');

    lyField.Value = 1;
    lyField.Limits = [0 Inf];

    lyField.Layout.Row = 2;
    lyField.Layout.Column = 2;

    %% Boundary Conditions Panel

    % Create the panel for configuring the four domain boundaries.
    boundaryPanel = uipanel(contentLayout);

    boundaryPanel.Title = 'Boundary Conditions';
    boundaryPanel.FontSize = 14;
    boundaryPanel.FontWeight = 'bold';
    boundaryPanel.ForegroundColor = [40 91 98] / 255;
    boundaryPanel.BackgroundColor = [247 250 250] / 255;

    boundaryPanel.Layout.Row = 2;
    boundaryPanel.Layout.Column = 1;

    %% Boundary Conditions Layout

    % Arrange the boundary configuration controls in three columns:
    %   Column 1: Boundary side.
    %   Column 2: Boundary condition type.
    %   Column 3: Mathematical boundary expression.
    boundaryLayout = uigridlayout(boundaryPanel, [6 3]);

    boundaryLayout.RowHeight = ...
        {25, 35, 35, 35, 35, 30};

    boundaryLayout.ColumnWidth = ...
        {100, 130, '1x'};

    boundaryLayout.Padding = [15 10 15 10];
    boundaryLayout.ColumnSpacing = 10;
    boundaryLayout.RowSpacing = 5;

    %% Boundary Condition Column Headers

    % Create the column header for the domain sides.
    sideHeader = uilabel(boundaryLayout);
    sideHeader.Text = 'Side';
    sideHeader.FontWeight = 'bold';
    sideHeader.FontSize = 12;
    sideHeader.Layout.Row = 1;
    sideHeader.Layout.Column = 1;

    % Create the column header for the boundary condition types.
    typeHeader = uilabel(boundaryLayout);
    typeHeader.Text = 'Type';
    typeHeader.FontWeight = 'bold';
    typeHeader.FontSize = 12;
    typeHeader.Layout.Row = 1;
    typeHeader.Layout.Column = 2;

    % Create the column header for the boundary expressions.
    functionHeader = uilabel(boundaryLayout);
    functionHeader.Text = 'Boundary Function';
    functionHeader.FontWeight = 'bold';
    functionHeader.FontSize = 12;
    functionHeader.Layout.Row = 1;
    functionHeader.Layout.Column = 3;

    %% Left Boundary

    % Create the label identifying the left boundary.
    leftLabel = uilabel(boundaryLayout);
    leftLabel.Text = 'Left';
    leftLabel.Layout.Row = 2;
    leftLabel.Layout.Column = 1;

    % Create the dropdown for the left boundary condition type.
    leftType = uidropdown(boundaryLayout);
    leftType.Items = {'Dirichlet', 'Neumann'};
    leftType.Value = 'Dirichlet';
    leftType.Layout.Row = 2;
    leftType.Layout.Column = 2;

    % Create the mathematical expression input for the left boundary.
    leftFunction = uieditfield(boundaryLayout, 'text');
    leftFunction.Value = '0';
    leftFunction.Layout.Row = 2;
    leftFunction.Layout.Column = 3;

    %% Right Boundary

    % Create the label identifying the right boundary.
    rightLabel = uilabel(boundaryLayout);
    rightLabel.Text = 'Right';
    rightLabel.Layout.Row = 3;
    rightLabel.Layout.Column = 1;

    % Create the dropdown for the right boundary condition type.
    rightType = uidropdown(boundaryLayout);
    rightType.Items = {'Dirichlet', 'Neumann'};
    rightType.Value = 'Dirichlet';
    rightType.Layout.Row = 3;
    rightType.Layout.Column = 2;

    % Create the mathematical expression input for the right boundary.
    rightFunction = uieditfield(boundaryLayout, 'text');
    rightFunction.Value = '0';
    rightFunction.Layout.Row = 3;
    rightFunction.Layout.Column = 3;

    %% Bottom Boundary

    % Create the label identifying the bottom boundary.
    bottomLabel = uilabel(boundaryLayout);
    bottomLabel.Text = 'Bottom';
    bottomLabel.Layout.Row = 4;
    bottomLabel.Layout.Column = 1;

    % Create the dropdown for the bottom boundary condition type.
    bottomType = uidropdown(boundaryLayout);
    bottomType.Items = {'Dirichlet', 'Neumann'};
    bottomType.Value = 'Dirichlet';
    bottomType.Layout.Row = 4;
    bottomType.Layout.Column = 2;

    % Create the mathematical expression input for the bottom boundary.
    bottomFunction = uieditfield(boundaryLayout, 'text');
    bottomFunction.Value = '0';
    bottomFunction.Layout.Row = 4;
    bottomFunction.Layout.Column = 3;

    %% Top Boundary

    % Create the label identifying the top boundary.
    topLabel = uilabel(boundaryLayout);
    topLabel.Text = 'Top';
    topLabel.Layout.Row = 5;
    topLabel.Layout.Column = 1;

    % Create the dropdown for the top boundary condition type.
    topType = uidropdown(boundaryLayout);
    topType.Items = {'Dirichlet', 'Neumann'};
    topType.Value = 'Dirichlet';
    topType.Layout.Row = 5;
    topType.Layout.Column = 2;

    % Create the mathematical expression input for the top boundary.
    topFunction = uieditfield(boundaryLayout, 'text');
    topFunction.Value = '0';
    topFunction.Layout.Row = 5;
    topFunction.Layout.Column = 3;

    %% Boundary Function Information

    % Inform the user which independent variable must be used
    % for each boundary expression.
    boundaryInfo = uilabel(boundaryLayout);

    boundaryInfo.Text = ...
        'Use y for Left/Right and x for Bottom/Top.';

    boundaryInfo.FontSize = 11;
    boundaryInfo.FontColor = [102 119 128] / 255;

    boundaryInfo.Layout.Row = 6;
    boundaryInfo.Layout.Column = [1 3];

    %% Solution Mode Panel

    % Create the panel for selecting the simulation execution mode.
    solutionPanel = uipanel(contentLayout);

    solutionPanel.Title = 'Solution Mode';
    solutionPanel.FontSize = 14;
    solutionPanel.FontWeight = 'bold';
    solutionPanel.ForegroundColor = [40 91 98] / 255;
    solutionPanel.BackgroundColor = [247 250 250] / 255;

    solutionPanel.Layout.Row = 3;
    solutionPanel.Layout.Column = 1;

    %% Solution Mode Layout

    % Arrange the execution mode, grid resolution, numerical solver,
    % and Preset mode information in two columns.
    solutionLayout = uigridlayout(solutionPanel, [4 2]);

    solutionLayout.RowHeight = {35, 35, 35, 45};
    solutionLayout.ColumnWidth = {150, '1x'};

    solutionLayout.Padding = [15 10 15 10];
    solutionLayout.ColumnSpacing = 10;
    solutionLayout.RowSpacing = 5;

    %% Execution Mode Selection

    % Create the label for the execution mode dropdown.
    modeLabel = uilabel(solutionLayout);

    modeLabel.Text = 'Execution Mode:';
    modeLabel.FontWeight = 'bold';
    modeLabel.FontSize = 12;
    modeLabel.Layout.Row = 1;
    modeLabel.Layout.Column = 1;

    % Create the dropdown for selecting Preset or Manual mode.
    modeDropdown = uidropdown(solutionLayout);

    modeDropdown.Items = {'Preset', 'Manual'};
    modeDropdown.Value = 'Preset';

    modeDropdown.Layout.Row = 1;
    modeDropdown.Layout.Column = 2;

    %% Grid Resolution Selection

    % Create the label for the grid resolution dropdown.
    gridLabel = uilabel(solutionLayout);

    gridLabel.Text = 'Grid Resolution (M):';
    gridLabel.FontWeight = 'bold';
    gridLabel.FontSize = 12;
    gridLabel.Layout.Row = 2;
    gridLabel.Layout.Column = 1;

    % Create the dropdown containing the supported grid resolutions.
    gridDropdown = uidropdown(solutionLayout);

    gridDropdown.Items = {'10', '20', '40', '80', '160'};
    gridDropdown.Value = '20';
    gridDropdown.Enable = 'off';

    gridDropdown.Layout.Row = 2;
    gridDropdown.Layout.Column = 2;

    %% Numerical Solver Selection

    % Create the label for the numerical solver dropdown.
    solverLabel = uilabel(solutionLayout);
    solverLabel.Text = 'Numerical Solver:';
    solverLabel.FontWeight = 'bold';
    solverLabel.FontSize = 12;

    solverLabel.Layout.Row = 3;
    solverLabel.Layout.Column = 1;

    % Create the dropdown containing all supported numerical solvers.
    solverDropdown = uidropdown(solutionLayout);

    solverDropdown.Items = { ...
        'backslash', ...
        'gaussian', ...
        'lu', ...
        'jacobi', ...
        'gauss-seidel', ...
        'sor'};

    solverDropdown.Value = 'backslash';
    solverDropdown.Enable = 'off';

    solverDropdown.Layout.Row = 3;
    solverDropdown.Layout.Column = 2;

    %% Preset Mode Information

    % Explain the automatic execution of all predefined combinations
    % of grid resolutions and numerical solvers.
    presetInfo = uilabel(solutionLayout);

    presetInfo.Text = ...
        ['Preset Mode automatically executes all predefined grid ', ...
        'resolutions (M = 10, 20, 40, 80, 160) and all six ', ...
        'numerical solvers.'];

    presetInfo.FontSize = 12;
    presetInfo.FontColor = [102 119 128] / 255;
    presetInfo.WordWrap = 'on';
    presetInfo.HorizontalAlignment = 'left';

    presetInfo.Layout.Row = 4;
    presetInfo.Layout.Column = [1 2];

    %% Navigation Button Layout

    % Create a separate layout for the navigation button.
    navigationLayout = uigridlayout(contentLayout, [1 2]);

    navigationLayout.ColumnWidth = {'1x', 100};
    navigationLayout.RowHeight = {'1x'};

    navigationLayout.Padding = [0 0 0 0];
    navigationLayout.ColumnSpacing = 10;

    navigationLayout.Layout.Row = 4;
    navigationLayout.Layout.Column = 1;

    %% Next Button

    % Create the button used to proceed to configuration validation
    % and simulation execution.
    nextButton = uibutton(navigationLayout, 'push');

    nextButton.Text = 'Next';
    nextButton.FontSize = 14;
    nextButton.FontWeight = 'bold';
    nextButton.FontColor = [1 1 1];
    nextButton.BackgroundColor = [40 91 98] / 255;

    nextButton.Layout.Row = 1;
    nextButton.Layout.Column = 2;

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
    footer.ButtonPushedFcn = @(src,event) ...
        web('https://github.com/nthpap','-browser');

    %% Return Components

    % Collect the UI component handles in a structure so that
    % other application functions can access the required controls.
    components = struct();

    % Main application layout and header.
    components.mainLayout = mainLayout;
    components.header = header;
    components.contentPanel = contentPanel;
    components.footer = footer;

    % Problem definition components.
    components.contentLayout = contentLayout;
    components.problemPanel = problemPanel;
    components.lxField = lxField;
    components.lyField = lyField;

    % Boundary condition components.
    components.boundaryPanel = boundaryPanel;
    components.boundaryLayout = boundaryLayout;

    components.leftType = leftType;
    components.rightType = rightType;
    components.bottomType = bottomType;
    components.topType = topType;

    components.leftFunction = leftFunction;
    components.rightFunction = rightFunction;
    components.bottomFunction = bottomFunction;
    components.topFunction = topFunction;

    % Solution mode components.
    components.solutionPanel = solutionPanel;
    components.solutionLayout = solutionLayout;

    components.modeDropdown = modeDropdown;
    components.gridDropdown = gridDropdown;
    components.solverDropdown = solverDropdown;

    components.presetInfo = presetInfo;

    % Navigation components.
    components.navigationLayout = navigationLayout;
    components.nextButton = nextButton;

    %% Mode Selection Callback

    % Update the availability of the grid resolution and numerical
    % solver dropdowns whenever the execution mode changes.
    modeDropdown.ValueChangedFcn = @(src,event) ...
        update_mode_selection( ...
        modeDropdown, gridDropdown, solverDropdown);

end


%% Update Mode Selection

function update_mode_selection(modeDropdown, gridDropdown, solverDropdown)

    %% Update Manual Mode Options

    % Enable the grid resolution and solver selections when Manual mode
    % is active.
    if strcmp(modeDropdown.Value, 'Manual')

        gridDropdown.Enable = 'on';
        solverDropdown.Enable = 'on';

    else

        % Disable manual configuration options in Preset mode.
        gridDropdown.Enable = 'off';
        solverDropdown.Enable = 'off';

    end

end
