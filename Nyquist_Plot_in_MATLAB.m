%% Nyquist Plot in MATLAB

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

%% Nyquist Plot

figure;

nyquist(G);

grid on;

title('Nyquist Plot');

%% Pole-Zero Map

figure;

pzmap(G);

grid on;

title('Pole-Zero Map');