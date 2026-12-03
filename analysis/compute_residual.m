%% ========================================================================
% FILE: compute_residual.m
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

function residual = compute_residual(A, b, u)

%% Compute residual vector

r = A*u - b;

%% Compute residual metrics

residual.absolute = norm(r, 2);

if norm(b, 2) > 0
    residual.relative = norm(r, 2) / norm(b, 2);
else
    residual.relative = norm(r, 2);
end

residual.maximum = norm(r, inf);

end