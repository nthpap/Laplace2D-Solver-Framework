%% ========================================================================
% FILE: set_boundary_conditions.m
% 
% DESCRIPTION:
%
% Assigns a boundary condition to a domain side.
%
% Inputs:
%   problem - Structure defining the computational problem.
%   side    - Domain side where the boundary condition is applied:
%             'left', 'right', 'bottom', or 'top'.
%   type    - Boundary condition type: 'Dirichlet' or 'Neumann'.
%   func    - Function handle defining the boundary condition.
%
% Output:
%   problem - Updated problem structure containing the assigned
%             boundary condition.
%
% The function validates the supplied side, boundary type, and
% function handle before storing the boundary condition.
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


function problem = set_boundary_conditions(problem, side, type, func)

    %% Validate Boundary Side

    % Ensure that the specified side corresponds to a valid domain boundary.
    valid_sides = {'left', 'right', 'bottom', 'top'};

    if ~ischar(side) || ~any(strcmpi(side, valid_sides))
        error('Invalid boundary side.');
    end
    
    %% Validate Boundary type

    % Only Dirichlet and Neumann boundary conditions are supported.
    valid_types = {'Dirichlet', 'Neumann'};
    
    if ~ischar(type) || ~any(strcmpi(type, valid_types))
        error('Boundary type must be Dirichlet or Neumann.');
    end
    
    %% Validate Boundary Function

    % The boundary condition must be provided as a function handle.
    if ~isa(func, 'function_handle')
        error('Boundary condition must be a function handle.');
    end
    
    %% Store Boundary Condition

    % Assign the validated boundary type and function to the selected side.
    problem.boundary.(side).type = type;
    problem.boundary.(side).func = func;

end