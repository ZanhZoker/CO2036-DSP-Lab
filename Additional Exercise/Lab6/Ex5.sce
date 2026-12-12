
clc;
clear;
clf;

// Exercise 5: Output of an LTI System

// Frequency range
w = linspace(-%pi, %pi, 2001);

// Fourier transform of the input
X = 1 ./ (1 - 0.5*exp(-%i*w));

// Frequency response of the system
H = 1 + exp(-%i*w);

// Fourier transform of the output
Y = X .* H;

// Magnitude spectrum
magY = abs(Y);

// Phase spectrum
phaseY = %nan * ones(1, length(w));
idx = find(magY > 1e-10);
phaseY(idx) = atan(imag(Y(idx)), real(Y(idx)));

// Plot magnitude spectrum
subplot(2,1,1);
plot(w/%pi, magY, "b");
xtitle("Magnitude Spectrum of Y(w)", "w/pi", "|Y(w)|");

// Plot phase spectrum
subplot(2,1,2);
plot(w/%pi, phaseY, "r");
xtitle("Phase Spectrum of Y(w)", "w/pi", "Phase (rad)");
