%% Gain Margin and Phase Margin in MATLAB 

clc;
clear;
close all;

% Transfer Function
num = [100];
den = [1 10 100];

G = tf(num,den);

disp('Transfer Function:')
G

%% Step Response

figure;

step(G);

grid on;

title('Step Response');

xlabel('Time (seconds)');
ylabel('Amplitude');

%% Bode Plot with Stability Margins

figure;

margin(G);

grid on;

title('Bode Plot with Gain Margin and Phase Margin');

%% Display Stability Margins

[GM, PM, Wcg, Wcp] = margin(G);

disp('Gain Margin (GM):')
disp(GM)

disp('Phase Margin (PM):')
disp(PM)

disp('Gain Crossover Frequency (rad/s):')
disp(Wcg)

disp('Phase Crossover Frequency (rad/s):')
disp(Wcp)

%% Nyquist Plot

figure;

nyquist(G);

grid on;

title('Nyquist Plot');