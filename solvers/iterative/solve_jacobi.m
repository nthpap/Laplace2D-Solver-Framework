%% ========================================================================
% FILE: solve_jacobi.m
% 
% DESCRIPTION:
%
% Solve the linear system using the Jacobi iterative method.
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


function [u, k, converged] = solve_jacobi(A, b)

    %% Parameters
    
    tol = 1e-8;
    max_iter = 50000;
    
    %% System Dimensions
    
    n = length(b);
    
    if size(A,1) ~= n || size(A,2) ~= n
        error('Incompatible dimensions of A and b.');
    end
    
    %% Initial Approximation
    
    u = zeros(n,1);
    
    %% Extract Diagonal and Off-Diagonal Parts
    
    D = diag(A);
    R = A - spdiags(D,0,n,n);
    
    %% Check Diagonal Elements
    
    if any(D == 0)
        error('Matrix contains zero diagonal elements.');
    end
    
    %% Initialize Iteration Information
    
    k = 0;
    converged = false;
    
    %% Jacobi Iteration
    
    for k = 1:max_iter
    
        u_new = (b - R*u) ./ D;
    
        %% Convergence Criterion
    
        if norm(u_new-u,inf) < tol
    
            u = u_new;
            converged = true;
    
            return;
    
        end
    
        %% Update Approximation
    
        u = u_new;
    
    end

end

