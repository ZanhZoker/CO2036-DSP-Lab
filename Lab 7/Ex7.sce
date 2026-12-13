
clc;
clear;

// Linear convolution using FFT
function y = linear_fft(x, h)
    Lx = length(x);
    Lh = length(h);

    N = Lx + Lh - 1;

    // Zero-padding
    xp = [x zeros(1, N-Lx)];
    hp = [h zeros(1, N-Lh)];

    // Compute FFT
    X = fft(xp);
    H = fft(hp);

    // Multiplication in frequency domain
    Y = X .* H;

    // Inverse FFT
    y = ifft(Y);
endfunction

// Input signals
x = [1 2 3 4];
h = [1 2 3];

// Linear convolution using FFT
y1 = linear_fft(x, h);

// Linear convolution using conv()
y2 = conv(x, h);

// Display results
disp("Linear convolution using FFT:");
disp(y1);

disp("Linear convolution using conv():");
disp(y2);

// Compare results
err = max(abs(y1-y2));
mprintf("Maximum error: %e\n", err);

if err < 1e-10 then
    disp("Verification PASSED");
else
    disp("Verification FAILED");
end
