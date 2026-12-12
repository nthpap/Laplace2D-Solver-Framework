%% ========================================================================
% FILE: solve_lu.m
% 
% DESCRIPTION:
%
% Solves a linear system using LU factorization with partial pivoting.
%
% Inputs:
%   A - Coefficient matrix of the linear system.
%   b - Right-hand-side vector.
%
% Output:
%   u - Solution vector satisfying A*u = b.
%
% The coefficient matrix is factorized as P*A = L*U,
% where P is a permutation matrix, L is a lower triangular
% matrix, and U is an upper triangular matrix.
%
% The solution is obtained through two successive triangular
% systems:
%   1. Forward substitution:  L*y = P*b.
%   2. Backward substitution: U*u = y.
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

function u = solve_lu(A, b)

    %% LU Factorization with Partial Pivoting
    
    % Compute the LU factorization of the coefficient matrix.
    [L, U, P] = lu(A);
    
    %% Forward Substitution
    
    % Solve the lower triangular system.
    y = L \ (P * b);
    
    %% Backward Substitution
    
    % Solve the upper triangular system.
    u = U \ y;

end