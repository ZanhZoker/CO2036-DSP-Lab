
clc;
clear;
clf;

// Additional Exercise 4.9
// Magnitude and Phase Spectra for (a), (f), (g)

// Frequency range
w = linspace(-%pi, %pi, 2401);

// Function to calculate the DTFT
function X = dtft_calc(x, n, w)
    X = zeros(1, length(w));

    for k = 1:length(n)
        X = X + x(k)*exp(-%i*w*n(k));
    end
endfunction

// Function to calculate the phase spectrum
function p = phase_calc(X)
    p = %nan * ones(1, length(X));
    idx = find(abs(X) > 1e-10);

    p(idx) = atan(imag(X(idx)), real(X(idx)));
endfunction

// ---------------------------------
// Part (a): Rectangular sequence
// ---------------------------------

na = 0:5;
xa = ones(1, length(na));

Xa = dtft_calc(xa, na, w);

magXa = abs(Xa);
phaseXa = phase_calc(Xa);

// Magnitude spectrum of part (a)
subplot(3,2,1);
plot(w/%pi, magXa, "b");
xtitle("(a) Magnitude Spectrum", ...
       "w/pi", "|X(w)|");
ax = gca();
ax.grid = [-1 -1];

// Phase spectrum of part (a)
subplot(3,2,2);
plot(w/%pi, phaseXa, "r");
xtitle("(a) Phase Spectrum", ...
       "w/pi", "Phase (rad)");
ax = gca();
ax.grid = [-1 -1];

// ---------------------------------
// Part (f): Finite-duration signal
// ---------------------------------

nf = -4:4;
xf = 2 - 0.5*nf;

Xf = dtft_calc(xf, nf, w);

magXf = abs(Xf);
phaseXf = phase_calc(Xf);

// Magnitude spectrum of part (f)
subplot(3,2,3);
plot(w/%pi, magXf, "b");
xtitle("(f) Magnitude Spectrum", ...
       "w/pi", "|X(w)|");
ax = gca();
ax.grid = [-1 -1];

// Phase spectrum of part (f)
subplot(3,2,4);
plot(w/%pi, phaseXf, "r");
xtitle("(f) Phase Spectrum", ...
       "w/pi", "Phase (rad)");
ax = gca();
ax.grid = [-1 -1];

// ---------------------------------
// Part (g): Odd sequence
// ---------------------------------

ng = -2:2;
xg = [-2 -1 0 1 2];

Xg = dtft_calc(xg, ng, w);

magXg = abs(Xg);
phaseXg = phase_calc(Xg);

// Magnitude spectrum of part (g)
subplot(3,2,5);
plot(w/%pi, magXg, "b");
xtitle("(g) Magnitude Spectrum", ...
       "w/pi", "|X(w)|");
ax = gca();
ax.grid = [-1 -1];

// Phase spectrum of part (g)
subplot(3,2,6);
plot(w/%pi, phaseXg, "r");
xtitle("(g) Phase Spectrum", ...
       "w/pi", "Phase (rad)");
ax = gca();
ax.grid = [-1 -1];

// Verify the DC components
mprintf("Part (a): X(0) = %.6f\n", sum(xa));
mprintf("Part (f): X(0) = %.6f\n", sum(xf));
mprintf("Part (g): X(0) = %.6f\n", sum(xg));
