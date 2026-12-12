
clc;
clear;
clf;

// Exercise 3: Magnitude and Phase Spectra

w = linspace(-%pi, %pi, 2401);

// Signal 1
X1 = 1 ./ (1 - 0.1*exp(-%i*w));

magX1 = abs(X1);
phaseX1 = atan(imag(X1), real(X1));

// Signal 2
X2 = 1 + exp(-%i*w) ...
       + exp(-2*%i*w) ...
       + exp(-3*%i*w);

magX2 = abs(X2);

// Phase is undefined at spectral zeros
phaseX2 = %nan * ones(1, length(w));
idx = find(magX2 > 1e-10);
phaseX2(idx) = atan(imag(X2(idx)), real(X2(idx)));

// Magnitude spectrum of signal 1
subplot(2,2,1);
plot(w/%pi, magX1, "b");
xtitle("Magnitude Spectrum of X1(w)", ...
       "w/pi", "|X1(w)|");
a = gca();
a.grid = [-1 -1];

// Phase spectrum of signal 1
subplot(2,2,2);
plot(w/%pi, phaseX1, "r");
xtitle("Phase Spectrum of X1(w)", ...
       "w/pi", "Phase (rad)");
a = gca();
a.grid = [-1 -1];

// Magnitude spectrum of signal 2
subplot(2,2,3);
plot(w/%pi, magX2, "b");
xtitle("Magnitude Spectrum of X2(w)", ...
       "w/pi", "|X2(w)|");
a = gca();
a.grid = [-1 -1];

// Phase spectrum of signal 2
subplot(2,2,4);
plot(w/%pi, phaseX2, "r");
xtitle("Phase Spectrum of X2(w)", ...
       "w/pi", "Phase (rad)");
a = gca();
a.grid = [-1 -1];
