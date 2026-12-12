%% ========================================================================
% FILE: solve_sor.m
% 
% DESCRIPTION:
%
% Solves a linear system using the Successive
% Over-Relaxation (SOR) iterative method.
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
% The coefficient matrix is decomposed into its diagonal,
% strictly lower triangular, and strictly upper triangular parts:
%
%   A = D + L + U
%
% The SOR iteration is expressed as:
%
%   (D + omega*L)*u^(k+1) =
%       omega*b - (omega*U + (omega-1)*D)*u^(k)
%
% The relaxation parameter omega controls the degree of relaxation:
%   0 < omega < 1 : Under-relaxation.
%   omega = 1     : Gauss-Seidel method.
%   1 < omega < 2 : Over-relaxation.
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

function [u, k, converged] = solve_sor(A, b)

    %% Iteration Parameters
    
    % Define the convergence tolerance, maximum number of iterations,
    % and relaxation parameter.
    tol = 1e-8;
    max_iter = 50000;
    omega = 1.7295;
    
    %% System Dimensions
    
    % Determine the number of unknowns.
    n = length(b);
    
    % Verify that A is a square matrix compatible with b.
    if size(A, 1) ~= n || size(A, 2) ~= n
        error('Incompatible dimensions of A and b.');
    end
    
    %% Matrix Decomposition
    
    % Decompose A into its diagonal and triangular components.
    D = spdiags(diag(A), 0, n, n);
    L = tril(A, -1);
    U = triu(A, 1);
    
    % The SOR method requires nonzero diagonal elements.
    if any(diag(A) == 0)
        error('Matrix contains zero diagonal elements.');
    end
    
    % Construct the lower triangular coefficient matrix.
    DL = D + omega * L;
    
    %% Initial Approximation
    
    % Initialize the solution estimate with zeros.
    u = zeros(n, 1);
    
    %% Initialize Iteration Information
    
    % Initialize the iteration counter and convergence status.
    k = 0;
    converged = false;
    
    %% SOR Iteration
    
    for k = 1:max_iter
    
        % Preserve the previous approximation.
        u_old = u;
    
        % Compute the next approximation using the SOR iteration.
        u = DL \ (omega * b - ...
            (omega * U + (omega - 1) * D) * u_old);
    
        %% Convergence Check
    
        % Check whether successive approximations differ by less
        % than the prescribed tolerance in the infinity norm.
        if norm(u - u_old, inf) < tol
    
            converged = true;
    
            return;
    
        end
    
    end

end

