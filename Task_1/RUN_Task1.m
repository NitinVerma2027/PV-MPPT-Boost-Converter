%% Master Runner Script for Task 1: PV Array Load Line Validation
clear; clc; close all;

% 1. Set current working directory to task1 folder
task1_dir = fileparts(mfilename('fullpath'));
cd(task1_dir);

% 2. Add subfolders (scripts, report_figures) to MATLAB path
addpath(genpath(task1_dir));

fprintf('====================================================\n');
fprintf('   Running Task 1: PV Array Load Line Validation     \n');
fprintf('====================================================\n\n');

% 3. Execute sweep script
run('run_Task1_sweep.m');

fprintf('\nTask 1 execution complete! Figures saved in task1/report_figures/\n');