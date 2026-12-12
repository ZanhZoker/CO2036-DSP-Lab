
clc;
clear;
clf;

// Additional Exercise 4.3(a)
// Fourier Transform of a Triangular Signal

tau = 1;
F = linspace(-5/tau, 5/tau, 2001);

// Calculate the Fourier transform
X = zeros(1, length(F));

for k = 1:length(F)
    if abs(F(k)) < 1e-10 then
        X(k) = tau;
    else
        X(k) = tau * (sin(%pi*F(k)*tau) / ...
               (%pi*F(k)*tau))^2;
    end
end

// Magnitude and phase
magX = abs(X);
phaseX = zeros(1, length(F));

// Phase is undefined at spectral zeros
phaseX(find(magX < 1e-10)) = %nan;

// Magnitude spectrum
subplot(2,1,1);
plot(F, magX, "b");
xtitle("Magnitude Spectrum", "F (Hz)", "|X(F)|");

// Phase spectrum
subplot(2,1,2);
plot(F, phaseX, "r");
xtitle("Phase Spectrum", "F (Hz)", "Phase (rad)");
