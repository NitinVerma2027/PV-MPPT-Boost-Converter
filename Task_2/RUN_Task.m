%% MASTER EXECUTION SCRIPT FOR PV BOOST MPPT
% File Name: RUN_Task2.m
clear; clc; close all;

% 1. Add subdirectories to MATLAB search path
addpath('scripts');
addpath('models');

% 2. Execute Simulink Model
model_name = 'Task2_PV_MPPT_Boost'; % Matches your .slx filename in /models
fprintf('Executing Simulink Model (%s.slx)...\n', model_name);
out = sim(model_name);

% 3. Run Analysis and Reporting
plot_mppt;
report_mppt;