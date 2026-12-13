clc;
clear;
clf;

N = 20;
n = 0:N-1;
x = sin(2*%pi*2*n/N);

plot2d3(n, x);
plot(n, x, 'o');
a = gca();
a.data_bounds = [-0.5, -1.2; N-0.5, 1.2];
xtitle("x(n)", "n", "Amplitude");
xgrid();