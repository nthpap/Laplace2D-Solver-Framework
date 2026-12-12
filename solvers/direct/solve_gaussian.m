%% ========================================================================
% FILE: solve_gaussian.m
% 
% DESCRIPTION:
%
% Solves a linear system using Gaussian elimination with partial pivoting.
%
% Inputs:
%   A - Coefficient matrix of the linear system.
%   b - Right-hand-side vector.
%
% Output:
%   u - Solution vector satisfying A*u = b.
%
% The system is solved in two stages:
%   1. Forward elimination with partial pivoting.
%   2. Back substitution.
%
% The implementation exploits the sparsity of the matrix by updating
% only the nonzero entries involved in the elimination process.
% A numerical pivot tolerance is used to detect singular or
% numerically singular systems.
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

function u = solve_gaussian(A, b)

    %% Initialization

    % Determine the number of unknowns.
    n = length(b);

    % Preserve the original matrix scale when defining the pivot tolerance.
    matrix_scale = norm(A, inf);
    pivot_tol = eps(matrix_scale);

    %% Forward Elimination with Partial Pivoting

    for k = 1:n-1

        % Identify nonzero elements in the current pivot column,
        % starting from the diagonal position.
        [rows, ~, values] = find(A(k:n, k));

        % Check whether a suitable pivot candidate exists.
        if isempty(values)
            error('Matrix is singular or numerically singular.');
        end

        % Select the largest absolute element as the pivot candidate.
        [pivot_value, pivot_index] = max(abs(values));

        % Reject pivots that are zero or numerically negligible.
        if pivot_value <= pivot_tol
            error('Matrix is singular or numerically singular.');
        end

        % Determine the corresponding row in the original matrix.
        pivot_row = k + rows(pivot_index) - 1;

        % Move the selected pivot row into the current position.
        if pivot_row ~= k

            A([k, pivot_row], :) = A([pivot_row, k], :);
            b([k, pivot_row]) = b([pivot_row, k]);

        end

        % Identify nonzero entries of the pivot row to the right
        % of the diagonal position.
        [~, pivot_cols, pivot_values] = find(A(k, k+1:n));

        % Convert local column indices to global matrix indices.
        pivot_cols = pivot_cols + k;

        % Identify rows containing nonzero entries below the pivot.
        [relative_rows, ~, column_values] = find(A(k+1:n, k));

        % Convert local row indices to global matrix indices.
        affected_rows = relative_rows + k;

        % Eliminate only the rows containing nonzero entries
        % in the current pivot column.
        for j = 1:length(affected_rows)

            i = affected_rows(j);

            % Calculate the elimination multiplier.
            m = column_values(j) / A(k, k);

            % Update only the nonzero positions of the pivot row.
            if ~isempty(pivot_cols)

                A(i, pivot_cols) = A(i, pivot_cols) ...
                    - m * pivot_values;

            end

            % Set the eliminated entry below the pivot to zero.
            A(i, k) = 0;

            % Apply the same row operation to the right-hand side.
            b(i) = b(i) - m * b(k);

        end

    end

    %% Final Pivot Validation

    % Check whether the final diagonal element is numerically negligible.
    if abs(A(n, n)) <= pivot_tol
        error('Matrix is singular or numerically singular.');
    end

    %% Back Substitution

    % Initialize the solution vector.
    u = zeros(n, 1);

    % Solve the resulting upper triangular system.
    for i = n:-1:1

        u(i) = (b(i) - A(i, i+1:n) * u(i+1:n)) / A(i, i);

    end

end