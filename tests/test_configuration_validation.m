

function test_configuration_validation()

    %% Create Configuration Screen

    fig = uifigure( ...
        'Name', 'Configuration Validation Test', ...
        'Visible', 'off');

    components = create_configuration_screen(fig);

    %% Test 1: Default Configuration

    [isValid, config, message] = ...
        validate_configuration(components);

    assert(isValid, ...
        ['Default configuration failed: ', message]);

    assert(config.Lx == 1);
    assert(config.Ly == 1);
    assert(strcmp(config.mode, 'Preset'));

    disp('Test 1 passed: Default configuration.');

    %% Test 2: Manual Mode

    components.modeDropdown.Value = 'Manual';

    [isValid, config, message] = ...
        validate_configuration(components);

    assert(isValid, ...
        ['Manual configuration failed: ', message]);

    assert(config.M == 20);
    assert(strcmp(config.solver, 'backslash'));

    disp('Test 2 passed: Manual configuration.');

    %% Test 3: Invalid Domain Length

    components.lxField.Value = 0;

    [isValid, ~, message] = ...
        validate_configuration(components);

    assert(~isValid);
    assert(~isempty(message));

    components.lxField.Value = 1;

    disp('Test 3 passed: Invalid domain detection.');

    %% Test 4: Empty Boundary Function

    components.leftFunction.Value = '';

    [isValid, ~, message] = ...
        validate_configuration(components);

    assert(~isValid);
    assert(~isempty(message));

    components.leftFunction.Value = '0';

    disp('Test 4 passed: Empty boundary detection.');

    %% Test 5: Unsupported Mathematical Function

    components.topFunction.Value = 'unknown(x)';

    [isValid, ~, message] = ...
        validate_configuration(components);

    assert(~isValid);
    assert(~isempty(message));

    components.topFunction.Value = '0';

    disp('Test 5 passed: Unsupported function detection.');

    %% Test 6: Valid Mathematical Expression

    components.topFunction.Value = '400*x.*(1-x)';

    [isValid, config, message] = ...
        validate_configuration(components);

    assert(isValid, ...
        ['Valid mathematical expression failed: ', message]);

    disp('Test 6 passed: Valid mathematical expression.');

    %% Test 7: Incorrect Variable on Left Boundary

    components.leftFunction.Value = '400*x';

    [isValid, ~, message] = ...
        validate_configuration(components);

    assert(~isValid);
    assert(~isempty(message));

    components.leftFunction.Value = '0';

    disp('Test 7 passed: Left boundary variable validation.');

    %% Test 8: Incorrect Variable on Top Boundary

    components.topFunction.Value = '400*y';

    [isValid, ~, message] = ...
        validate_configuration(components);

    assert(~isValid);
    assert(~isempty(message));

    components.topFunction.Value = '400*x.*(1-x)';

    disp('Test 8 passed: Top boundary variable validation.');

    %% Test 9: Boundary Function Handle Storage

    [isValid, config, message] = ...
        validate_configuration(components);

    assert(isValid, ...
        ['Boundary handle storage failed: ', message]);

    assert(isfield(config, 'boundary'));

    sides = {'left', 'right', 'bottom', 'top'};

    for k = 1:numel(sides)

        side = sides{k};

        assert(isfield(config.boundary, side));
        assert(isfield(config.boundary.(side), 'type'));
        assert(isfield(config.boundary.(side), 'func'));

        assert(isa(config.boundary.(side).func, 'function_handle'));

    end

    disp('Test 9 passed: Boundary function handle storage.');

    %% Test 10: Evaluate Stored Boundary Function

    top_values = config.boundary.top.func([0 0.5 1]);

    expected_values = [0 100 0];

    assert(max(abs(top_values - expected_values)) < 1e-10);

    disp('Test 10 passed: Stored boundary function evaluation.');

    %% Close Test Window

    delete(fig);

    disp(' ');
    disp('All configuration validation tests passed.');

end
