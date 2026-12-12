%% ========================================================================
% FILE: compute_performance.m
% 
% DESCRIPTION:
%
% Collects and calculates computational performance
% metrics for a numerical simulation.
%
% Inputs:
%   assembly_time - Time required to assemble the linear system (seconds).
%   solver_time   - Time required to solve the linear system (seconds).
%
% Output:
%   performance  - Structure containing:
%                  assembly_time : System assembly time.
%                  solver_time   : Linear system solution time.
%                  total_time    : Total computational time.
%
% The total execution time is calculated as the sum of the
% assembly and solver times.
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

function performance = compute_performance( ...
    assembly_time, solver_time)

    %% Store Computational Times
    
    % Store the time required to assemble the linear system.
    performance.assembly_time = assembly_time;
    
    % Store the time required to solve the linear system.
    performance.solver_time = solver_time;
    
    %% Calculate Total Execution Time
    
    % Compute the total computational time.
    performance.total_time = assembly_time + solver_time;

end