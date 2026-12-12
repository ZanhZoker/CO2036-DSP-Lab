
clc;
clear;
clf;

// Additional Exercise 4.2
// Fourier Transform of Exponential Signals

A = 1;
a = 1;

F = linspace(-5, 5, 2001);

// Part (a): One-sided exponential signal
X1 = A ./ (a + %i*2*%pi*F);

magX1 = abs(X1);
phaseX1 = atan(imag(X1), real(X1));

// Part (b): Two-sided exponential signal
X2 = 2*A*a ./ (a^2 + (2*%pi*F).^2);

magX2 = abs(X2);
phaseX2 = zeros(1, length(F));

// Part (a): Magnitude spectrum
subplot(2,2,1);
plot(F, magX1, "b");
xtitle("(a) Magnitude Spectrum", ...
       "F (Hz)", "|X(F)|");
ax = gca();
ax.grid = [-1 -1];

// Part (a): Phase spectrum
subplot(2,2,2);
plot(F, phaseX1, "r");
xtitle("(a) Phase Spectrum", ...
       "F (Hz)", "Phase (rad)");
ax = gca();
ax.grid = [-1 -1];

// Part (b): Magnitude spectrum
subplot(2,2,3);
plot(F, magX2, "b");
xtitle("(b) Magnitude Spectrum", ...
       "F (Hz)", "|X(F)|");
ax = gca();
ax.grid = [-1 -1];

// Part (b): Phase spectrum
subplot(2,2,4);
plot(F, phaseX2, "r");
xtitle("(b) Phase Spectrum", ...
       "F (Hz)", "Phase (rad)");
ax = gca();
ax.grid = [-1 -1];
ax.data_bounds = [-5,-1;5,1];
