% BMI_Calculator.m // Mechaphysics // Dec 6 2025
% This script will take your current weight and height and will use them to calculate your
% BMI. It will then further label you "underweight," "healthy,"
% "overweight," "obese," or "extremely obese."
close all; clear; clc;
choice = 1;
while choice == 1
%% Gathering information
Units = input(['Hello! Welcome to BMI_Calculator.m, a program to help you find your Body Mass Index, and what category it falls into health-wise!\n' ...
    'Before we start, a question: what units would you like to input? Type 1 for Metric (cm/kg) and 2 for Imperial (in/lbs):\n']);
if Units == 1
    weight = input(['Perfect! What is your weight in kg?\n' ...
        '']);
    cmheight = input(['Nice! Now what is your height in cm?\n' ...
        '']);
    height = cmheight / 100;
elseif Units == 2
    imperialweight = input(['Perfect! What is your weight in lbs?\n' ...
        '']);
    imperialheight = input(['Nice! Now what is your height in in?\n' ...
        '']);
    weight = imperialweight * 0.4536;
    height = imperialheight * 0.0254;
else
    disp('Please input a number, 1 for Metric, 2 for Imperial');
    return;
end

%% Results
bmi = weight / (height^2);
fprintf(['Calculation complete! Your Body Mass Index is %.2f.\n' ...
    ''], bmi)

% Determine BMI category based on calculated BMI
if bmi < 18.5
    category = 'underweight';
elseif bmi < 24.9
    category = 'healthy';
elseif bmi < 29.9
    category = 'overweight';
elseif bmi < 34.9
    category = 'obese';
else
    category = 'extremely obese';
end

fprintf('This means that you are %s.', category)
choice = input(['\n' ...
    'Would you like to try again? Type "1" for yes, and "2" for no.\n']);
end