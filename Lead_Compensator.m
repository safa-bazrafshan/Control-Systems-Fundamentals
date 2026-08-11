%% Lead Compensator Design in MATLAB

clc;
clear;
close all;

% Original Transfer Function
num = [1];
den = [1 2 1];

G = tf(num,den);

disp('Original Transfer Function:')
G

%% Step Response of Original System

figure;

step(G)

grid on

title('Original System Step Response')

xlabel('Time (seconds)')
ylabel('Amplitude')

%% Lead Compensator

numC = [5 5];
denC = [1 5];

Gc = tf(numC,denC);

disp('Lead Compensator:')
Gc

%% Compensated System

G_new = series(Gc,G);

disp('Compensated System:')
G_new

%% Step Response Comparison

figure;

step(G,'b',G_new,'r')

grid on

legend('Original System','Lead Compensated System',...
'Location','southeast')

title('Step Response Comparison')

xlabel('Time (seconds)')
ylabel('Amplitude')

%% Bode Plot Comparison

figure;

bode(G,'b',G_new,'r')

grid on

legend('Original System','Lead Compensated System')

title('Bode Plot Comparison')

%% Pole-Zero Maps

figure;

subplot(1,2,1)

pzmap(G)

grid on

title('Original System')

subplot(1,2,2)

pzmap(G_new)

grid on

title('Lead Compensated System')

%% Step Response Characteristics

disp(' ')
disp('Original System Step Information:')
stepinfo(G)

disp(' ')
disp('Lead Compensated System Step Information:')
stepinfo(G_new)