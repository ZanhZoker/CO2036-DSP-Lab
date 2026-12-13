
clc;
clear;

// Circular convolution using FFT
function y = circular_fft(x, h)
    X = fft(x);
    H = fft(h);
    Y = X .* H;
    y = ifft(Y);
endfunction

// Circular convolution using direct method
function y = circular_direct(x, h)
    N = length(x);
    y = zeros(1, N);

    for n = 0:N-1
        for m = 0:N-1
            k = pmodulo(n-m, N);
            y(n+1) = y(n+1) + x(m+1)*h(k+1);
        end
    end
endfunction

// Input signals
x = [1 2 3 4];
h = [1 1 0 0];

// Calculate circular convolution
y1 = circular_fft(x, h);
y2 = circular_direct(x, h);

// Display results
disp("Circular convolution using FFT:");
disp(y1);

disp("Circular convolution using direct method:");
disp(y2);

// Compare results
err = max(abs(y1-y2));
mprintf("Maximum error: %e\n", err);

if err < 1e-10 then
    disp("Verification PASSED");
else
    disp("Verification FAILED");
end
