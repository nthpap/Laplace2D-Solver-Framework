%% ========================================================================
% FILE: solve_backslash.m
% 
% DESCRIPTION:
% 
% Solves a linear system using MATLAB's backslash operator.
%
% Inputs:
%   A - Coefficient matrix of the linear system.
%   b - Right-hand-side vector.
%
% Output:
%   u - Solution vector satisfying A*u = b.
%
% MATLAB's backslash operator automatically selects an appropriate
% numerical method based on the properties of the coefficient matrix.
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

function u = solve_backslash(A, b)

    %% Solve Linear System
    
    % Compute the solution using MATLAB's built-in backslash operator.
    u = A \ b;

end
