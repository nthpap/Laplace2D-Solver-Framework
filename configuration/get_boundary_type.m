%% ========================================================================
% FILE: get_boundary_type.m
% 
% DESCRIPTION:
%
% TEST...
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

function type = get_boundary_type(problem)

%% Extract boundary conditions

sides = {'left', 'right', 'bottom', 'top'};

types = cell(1, length(sides));

for k = 1:length(sides)

    types{k} = lower(problem.boundary.(sides{k}).type);

end

%% Classify boundary configuration

has_dirichlet = any(strcmp(types, 'dirichlet'));
has_neumann   = any(strcmp(types, 'neumann'));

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