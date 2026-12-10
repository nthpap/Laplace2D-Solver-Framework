%% ========================================================================
% FILE: assemble_boundary_contribution.m
% 
% DESCRIPTION:
%
% Computes the contribution of a boundary condition to the discretized 
% linear system.
%
% Inputs:
%   boundary   - Structure containing the boundary condition type and
%                its associated function handle.
%   coordinate - Coordinate at which the boundary condition is evaluated.
%   h          - Grid spacing in the direction normal to the boundary.
%   c          - Coefficient associated with the discretized equation.
%
% Outputs:
%   a1  - Coefficient multiplying the first adjacent interior node.
%   a2  - Coefficient multiplying the second adjacent interior node.
%   rhs - Contribution to the right-hand side of the linear system.
%
% Dirichlet conditions contribute directly to the right-hand side.
% Neumann conditions are incorporated using a second-order
% one-sided finite-difference approximation.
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


function [a1, a2, rhs] = assemble_boundary_contribution( ...
    boundary, coordinate, h, c)

    %% Evaluate Boundary Function
    
    % Evaluate the prescribed boundary condition at the given coordinate.
    g = boundary.func(coordinate);
    
    %% Assemble Boundary Condition Contribution
    
        switch lower(boundary.type)
        
            case 'dirichlet'
        
                % Dirichlet condition: u = g.
                % No additional interior-node coefficients are introduced.
                a1 = 0;
                a2 = 0;
                rhs = c * g;
        
            case 'neumann'
        
                % Neumann condition: du/dn = g.
                % Apply a second-order one-sided finite-difference approximation:
                %
                % du/dn ≈ (3*ub - 4*u1 + u2) / (2*h)
                %
                % The resulting coefficients are incorporated into the
                % discretized equation and its right-hand side.        
                a1 = -4*c/3;
                a2 = c/3;
        
                rhs = 2*c*h*g/3;
        
            otherwise
        
                % Reject unsupported boundary condition types.
                error('Unsupported boundary condition type.');
        
        end
end