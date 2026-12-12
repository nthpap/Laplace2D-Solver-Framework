%% ========================================================================
% FILE: compute_residual.m
% 
% DESCRIPTION:
%
% Computes residual metrics for a computed solution.
%
% Inputs:
%   A - Coefficient matrix of the linear system.
%   b - Right-hand-side vector.
%   u - Computed solution vector.
%
% Output:
%   residual - Structure containing the following residual metrics:
%              absolute  : Euclidean norm of the residual vector.
%              relative  : Residual norm normalized by the norm of b.
%              maximum  : Infinity norm of the residual vector.
%
% The residual vector is defined as:
%
%   r = A*u - b
%
% These metrics quantify how accurately the computed solution
% satisfies the original linear system.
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

function residual = compute_residual(A, b, u)

    %% Compute Residual Vector
    
    % Calculate the difference between the computed and prescribed
    % right-hand sides of the linear system.
    r = A * u - b;
    
    %% Compute Residual Metrics
    
    % Calculate the absolute residual using the Euclidean norm.
    residual.absolute = norm(r, 2);
    
    % Calculate the relative residual when the right-hand side is nonzero.
    if norm(b, 2) > 0
    
        residual.relative = norm(r, 2) / norm(b, 2);
    
    else
    
        % Use the absolute residual when the norm of b is zero.
        residual.relative = norm(r, 2);
    
    end
    
    % Calculate the maximum absolute residual using the infinity norm.
    residual.maximum = norm(r, inf);

end