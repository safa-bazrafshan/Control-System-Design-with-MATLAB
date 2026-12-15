
%% EP09 - Gain and Phase Margins
% Control System Design with MATLAB

clc;
clear;
close all;

%% 1. Define the Plant

s = tf('s');

G = 1/(s^2 + 2*s + 10);

disp('Plant Transfer Function:');
G

%% 2. Define a Proportional Controller

K = 20;

C = K;

disp('Proportional Controller Gain:');
disp(K);

%% 3. Define the Open-Loop Transfer Function

L = C*G;

disp('Open-Loop Transfer Function:');
L

%% 4. Plot the Open-Loop Bode Diagram

figure;
bode(L);
grid on;
title('Open-Loop Bode Plot');

%% 5. Calculate Gain Margin and Phase Margin

[Gm, Pm, Wcg, Wcp] = margin(L);

disp('Gain Margin:');
disp(Gm);

disp('Phase Margin (degrees):');
disp(Pm);

disp('Phase Crossover Frequency (rad/s):');
disp(Wcg);

disp('Gain Crossover Frequency (rad/s):');
disp(Wcp);

%% 6. Convert Gain Margin to Decibels

Gm_dB = 20*log10(Gm);

disp('Gain Margin (dB):');
disp(Gm_dB);

%% 7. Plot the Bode Diagram with Stability Margins

figure;
margin(L);
grid on;
title('Bode Plot with Gain and Phase Margins');

%% 8. Check Closed-Loop Stability

T = feedback(L,1);

stable = isstable(T);

disp('Closed-Loop Transfer Function:');
T

disp('Is the Closed-Loop System Stable?');
disp(stable);

%% 9. Calculate Closed-Loop Poles

closed_loop_poles = pole(T);

disp('Closed-Loop Poles:');
disp(closed_loop_poles);

%% 10. Plot the Closed-Loop Step Response

figure;
step(T);
grid on;
title('Closed-Loop Step Response');
xlabel('Time (s)');
ylabel('Output');

%% 11. Analyze Closed-Loop Performance

info = stepinfo(T);

disp('Closed-Loop Performance:');
disp(info);
