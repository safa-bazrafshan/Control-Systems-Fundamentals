%% Routh-Hurwitz Stability Criterion in MATLAB

clc;
clear;
close all;

% Transfer Function
num = [100];
den = [1 10 100];

G = tf(num, den);

disp('Transfer Function:')
G

%% Step Response

figure;

step(G);

grid on;

title('Step Response');

xlabel('Time (seconds)');
ylabel('Amplitude');

%% Routh-Hurwitz Table

disp(' ')
disp('Routh-Hurwitz Table')

coeff = den;

n = length(coeff);
m = ceil(n/2);

R = zeros(n,m);

% First row
R(1,1:length(coeff(1:2:end))) = coeff(1:2:end);

% Second row
R(2,1:length(coeff(2:2:end))) = coeff(2:2:end);

% Remaining rows
for i = 3:n

    for j = 1:m-1

        R(i,j) = ((R(i-1,1)*R(i-2,j+1)) - (R(i-2,1)*R(i-1,j+1))) / R(i-1,1);

    end

end

disp(R)

%% Stability Check

firstColumn = R(:,1);

disp(' ')
disp('First Column of Routh Table:')
disp(firstColumn)

if all(firstColumn > 0)

    disp(' ')
    disp('System is Stable.')

else

    disp(' ')
    disp('System is Unstable.')

end

%% Pole Locations

p = pole(G);

figure;

plot(real(p), imag(p), 'bx', ...
    'MarkerSize', 14, ...
    'LineWidth', 3);

grid on;

xlabel('Real Axis');
ylabel('Imaginary Axis');

title('Pole Locations');

xlim([-10 2]);
ylim([-10 10]);

text(real(p(1))+0.4, imag(p(1)), 'Pole 1', ...
    'FontSize', 10);

text(real(p(2))+0.4, imag(p(2)), 'Pole 2', ...
    'FontSize', 10);