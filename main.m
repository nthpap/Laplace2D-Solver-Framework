%% ========================================================================
% FILE: main.m
% 
% DESCRIPTION:
%
% Main Entry Point: Initializes the MATLAB environment, configures the 
% project path, and launches the Laplace2D Solver Framework application.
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


clear; clc; close all;

%% Project Path Configuration

% Determine the root directory of the project and add all its
% subdirectories to the MATLAB search path.
project_path = fileparts(mfilename('fullpath'));
addpath(genpath(project_path));

%% Application Launch

% Start the main application interface.
main_app();
