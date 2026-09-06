%% Lead-Lag Compensator Design in MATLAB

clc;
clear;
close all;

% Original Plant
num = [1];
den = [1 2 1];

G = tf(num,den);

disp('Original Plant:')
G

%% Original Closed-Loop System

T = feedback(G,1);

disp('Original Closed-Loop System:')
T

%% Step Response of Original System

figure;

step(T)

grid on

title('Original System Step Response')

xlabel('Time (seconds)')
ylabel('Amplitude')

%% Lead-Lag Compensator

numC = [50 100 50];
denC = [10 51 5];

Gc = tf(numC,denC);

disp('Lead-Lag Compensator:')
Gc

%% Compensated Open-Loop System

L_new = series(Gc,G);

disp('Compensated Open-Loop System:')
L_new

%% Compensated Closed-Loop System

T_new = feedback(L_new,1);

disp('Lead-Lag Compensated Closed-Loop System:')
T_new

%% Step Response Comparison

figure;

step(T,'b',T_new,'r')

grid on

legend('Original System','Lead-Lag Compensated System', ...
    'Location','southeast')

title('Step Response Comparison')

xlabel('Time (seconds)')
ylabel('Amplitude')

%% Bode Plot Comparison

figure;

bode(G,'b',L_new,'r')

grid on

legend('Original System','Lead-Lag Compensated System')

title('Bode Plot Comparison')

%% Pole-Zero Maps

figure;

subplot(1,2,1)

pzmap(T)

grid on

title('Original Closed-Loop System')

subplot(1,2,2)

pzmap(T_new)

grid on

title('Lead-Lag Compensated Closed-Loop System')

%% Step Response Characteristics

disp(' ')
disp('Original System Step Information:')
stepinfo(T)

disp(' ')
disp('Lead-Lag Compensated System Step Information:')
stepinfo(T_new)

%% Steady-State Analysis

originalFinalValue = dcgain(T);
compensatedFinalValue = dcgain(T_new);

originalSteadyStateError = abs(1 - originalFinalValue);
compensatedSteadyStateError = abs(1 - compensatedFinalValue);

disp(' ')
disp('Steady-State Analysis:')

disp('Original Final Value:')
disp(originalFinalValue)

disp('Lead-Lag Compensated Final Value:')
disp(compensatedFinalValue)

disp('Original Steady-State Error:')
disp(originalSteadyStateError)

disp('Lead-Lag Compensated Steady-State Error:')
disp(compensatedSteadyStateError)