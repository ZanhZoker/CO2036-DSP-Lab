
clc;
clear;
clf;

// Exercise 4: Frequency Response of an LTI System

// Frequency range
w = linspace(-%pi, %pi, 2001);

// Frequency response
H = 1 ./ (1 + 0.1*exp(-%i*w) + 0.2*exp(-2*%i*w));

// Magnitude and phase
magH = abs(H);
phaseH = atan(imag(H), real(H));

// Magnitude spectrum
subplot(2,1,1);
plot(w/%pi, magH, "b");
xtitle("Magnitude Spectrum of H(w)", "w/pi", "|H(w)|");

// Phase spectrum
subplot(2,1,2);
plot(w/%pi, phaseH, "r");
xtitle("Phase Spectrum of H(w)", "w/pi", "Phase (rad)");
