
clc;
clear;
clf;

// Additional Exercise 4.5
// Power Density Spectrum

N = 8;
w0 = 2*%pi/N;

// Harmonic indices
k = -3:3;
w = k*w0;

// Fourier series coefficients
C = [0.25 0.5 1 2 1 0.5 0.25];

// Power at each harmonic
PSD = abs(C).^2;

// Plot normalized power spectrum
plot2d3(w/%pi, PSD);

xtitle("Power Density Spectrum", ...
       "w/pi", "|C(k)|^2");

// Calculate power in frequency domain
P_freq = sum(PSD);

// Calculate power in time domain
n = 0:N-1;

x = 2 + 2*cos(%pi*n/4) ...
      + cos(%pi*n/2) ...
      + 0.5*cos(3*%pi*n/4);

P_time = sum(abs(x).^2)/N;

mprintf("Power in frequency domain = %.6f\n", P_freq);
mprintf("Power in time domain = %.6f\n", P_time);
