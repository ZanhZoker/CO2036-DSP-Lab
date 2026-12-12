
clc;
clear;
clf;

// Additional Exercise 4.11
// Inverse Fourier Transform of a Complex Signal

// Define the original signal
function v = signal_x(n)
    v = bool2s(n == -3) ...
      - bool2s(n == -1) ...
      + 2*bool2s(n == 0) ...
      + 3*bool2s(n == 1);
endfunction

n = -6:4;

// Real component of y(n)
yr = (signal_x(n+2) + signal_x(-n-2))/2;

// Imaginary component of y(n)
yi = -(signal_x(n) - signal_x(-n))/2;

// Complex output signal
y = yr + %i*yi;

// Original signal
subplot(3,1,1);
plot2d3(n, signal_x(n));
xtitle("Original Signal x(n)", "n", "x(n)");

// Real part of output
subplot(3,1,2);
plot2d3(n, real(y));
xtitle("Real Part of y(n)", "n", "Re{y(n)}");

// Imaginary part of output
subplot(3,1,3);
plot2d3(n, imag(y));
xtitle("Imaginary Part of y(n)", "n", "Im{y(n)}");
