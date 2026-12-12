
clc;
clear;
clf;

// Additional Exercise 4.1
// Full-wave Rectified Sinusoid

A = 1;
tau = 1;
F0 = 1/tau;

// Generate the original signal
t = linspace(-3*tau, 3*tau, 2001);
x = A*abs(sin(%pi*t/tau));

// Fourier series coefficients
k = -10:10;
F = k*F0;

C = 2*A ./ (%pi*(1-4*k.^2));

// Power density spectrum
PSD = abs(C).^2;

// Original signal
subplot(2,1,1);
plot(t, x, "b");
xtitle("Full-Wave Rectified Sinusoid", ...
       "Time (s)", "x(t)");
a = gca();
a.grid = [-1 -1];

// Power density spectrum
subplot(2,1,2);
plot2d3(F, PSD);
xtitle("Power Density Spectrum", ...
       "Frequency (Hz)", "|C(k)|^2");
a = gca();
a.grid = [-1 -1];

// Power in time domain
P_time = A^2/2;

// Power in frequency domain
K = -1000:1000;
C_all = 2*A ./ (%pi*(1-4*K.^2));

P_freq = sum(abs(C_all).^2);

// Verify Parseval's relation
mprintf("Power in time domain = %.6f\n", P_time);
mprintf("Power in frequency domain = %.6f\n", P_freq);
mprintf("Absolute error = %.10f\n", ...
        abs(P_time-P_freq));
