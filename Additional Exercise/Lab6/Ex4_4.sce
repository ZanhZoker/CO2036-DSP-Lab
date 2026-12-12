
clc;
clear;
clf;

// Additional Exercise 4.4
// Fourier Series of a Periodic Signal

N = 6;
x = [3 2 1 0 1 2];

// Generate the periodic signal
n = -12:12;
xn = x(modulo(modulo(n,N)+N,N)+1);

// Calculate Fourier series coefficients
k = -3:2;
C = zeros(1, length(k));

for m = 1:length(k)
    C(m) = sum(x .* exp(-%i*2*%pi*k(m)*(0:N-1)/N))/N;
end

// Remove numerical errors
C(find(abs(C) < 1e-10)) = 0;

magC = abs(C);

idx = find(magC > 1e-10);
phaseC = atan(imag(C(idx)), real(C(idx)));
phaseC(find(abs(phaseC) < 1e-10)) = 0;

// Original periodic signal
subplot(3,1,1);
plot2d3(n, xn);
xtitle("Periodic Signal x(n)", "n", "x(n)");

// Magnitude spectrum
subplot(3,1,2);
plot2d3(k, magC);
xtitle("Magnitude Spectrum", "k", "|C(k)|");

// Phase spectrum
subplot(3,1,3);
plot2d(k(idx), phaseC, -4);
a = gca();
a.data_bounds = [-3,-%pi;2,%pi];
xtitle("Phase Spectrum", "k", "Phase (rad)");

// Verify Parseval's relation
P_time = sum(abs(x).^2)/N;
P_freq = sum(abs(C).^2);

mprintf("Power in time domain = %.6f\n", P_time);
mprintf("Power in frequency domain = %.6f\n", P_freq);
