%% ========================================================================
% FILE: get_boundary_type.m
% 
% DESCRIPTION:
%
% Determines the overall boundary condition configuration.
%
% Input:
%   problem - Structure containing the boundary condition definitions
%             for the four sides of the computational domain.
%
% Output:
%   type    - Overall boundary configuration:
%             'Dirichlet' : All sides have Dirichlet conditions.
%             'Neumann'   : All sides have Neumann conditions.
%             'Mixed'     : Both Dirichlet and Neumann conditions exist.
%
% An error is raised if no valid boundary condition type is found.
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

function type = get_boundary_type(problem)

    %% Extract Boundary Condition Types
    
    % Collect the boundary condition types from all four sides.
    sides = {'left', 'right', 'bottom', 'top'};
    
    types = cell(1, length(sides));
    
    % Convert each boundary type to lowercase for 
    % case-insensitive classification.
    for k = 1:length(sides)
    
        types{k} = lower(problem.boundary.(sides{k}).type);
    
    end
    
    %% Classify Boundary Configuration
    
    % Check whether Dirichlet and Neumann conditions are present.
    has_dirichlet = any(strcmp(types, 'dirichlet'));
    has_neumann   = any(strcmp(types, 'neumann'));
    
    % Determine the overall boundary configuration.
    if has_dirichlet && ~has_neumann
    
        type = 'Dirichlet';
    
    elseif has_dirichlet && has_neumann
    
        type = 'Mixed';
    
    elseif ~has_dirichlet && has_neumann
    
        type = 'Neumann';
    
    else
    
        error('No valid boundary conditions were found.');
    
    end

end