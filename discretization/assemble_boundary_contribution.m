%% ========================================================================
% FILE: assemble_boundary_contribution.m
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


function [a1, a2, rhs] = assemble_boundary_contribution( ...
    boundary, coordinate, h, c)

%% Evaluate boundary function

g = boundary.func(coordinate);

%% Apply boundary condition

    switch lower(boundary.type)
    
        case 'dirichlet'
    
            a1 = 0;
            a2 = 0;
            rhs = c * g;
    
        case 'neumann'
    
            % Second-order one-sided approximation:
            % du/dn = (3*ub - 4*u1 + u2)/(2*h)
    
            a1 = -4*c/3;
            a2 = c/3;
    
            rhs = 2*c*h*g/3;
    
        otherwise
    
            error('Unsupported boundary condition type.');
    
    end

end