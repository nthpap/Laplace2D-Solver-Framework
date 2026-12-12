%% ========================================================================
% FILE: solve_jacobi.m
% 
% DESCRIPTION:
%
% Solves a linear system using the Jacobi iterative method.
%
% Inputs:
%   A - Coefficient matrix of the linear system.
%   b - Right-hand-side vector.
%
% Outputs:
%   u         - Computed solution vector.
%   k         - Number of iterations performed.
%   converged - Logical flag indicating whether convergence was achieved.
%
% The method separates the coefficient matrix into its diagonal
% and off-diagonal components:
%
%   A = D + R
%
% The solution is iteratively updated according to:
%
%   u^(k+1) = D^(-1) * (b - R*u^(k))
%
% Convergence is determined by the infinity norm of the difference
% between two successive approximations.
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

function [u, k, converged] = solve_jacobi(A, b)

    %% Iteration Parameters
    
    % Define the convergence tolerance and maximum number of iterations.
    tol = 1e-8;
    max_iter = 50000;
    
    %% System Dimensions
    
    % Determine the number of unknowns.
    n = length(b);
    
    % Verify that A is a square matrix compatible with b.
    if size(A, 1) ~= n || size(A, 2) ~= n
        error('Incompatible dimensions of A and b.');
    end
    
    %% Initial Approximation
    
    % Initialize the solution estimate with zeros.
    u = zeros(n, 1);

    %% Matrix Decomposition
    
    % Extract the diagonal of A and construct the off-diagonal matrix.
    D = diag(A);
    R = A - spdiags(D, 0, n, n);
    
    %% Diagonal Validation
    
    % The Jacobi iteration requires nonzero diagonal elements.
    if any(D == 0)
        error('Matrix contains zero diagonal elements.');
    end

    %% Initialize Iteration Information
    
    % Initialize the iteration counter and convergence status.
    k = 0;
    converged = false;
    
    %% Jacobi Iteration
    
    for k = 1:max_iter
    
        % Compute the next approximation using the previous iterate.
        u_new = (b - R * u) ./ D;
    
        %% Convergence Check
    
        % Check whether successive approximations differ by less
        % than the prescribed tolerance in the infinity norm.
        if norm(u_new - u, inf) < tol
    
            u = u_new;
            converged = true;
    
            return;
    
        end
    
        %% Update Approximation
    
        % Accept the new approximation and proceed to the next iteration.
        u = u_new;
    
    end

end

