
clc;
clear;

// Input signals
x = rand(1,126);
g = rand(1,126);

N = length(x) + length(g) - 1;

// METHOD 1
y1 = conv(x,g);

// METHOD 2
X = fft([x zeros(1,120)]);
G = fft([g zeros(1,120)]);
Y = X .* G;
y2 = ifft(Y);

// METHOD 3
X = fft([x zeros(1,125)]);
G = fft([g zeros(1,125)]);
Y = X .* G;
y3 = ifft(Y);

// METHOD 4
X = fft([x zeros(1,130)]);
G = fft([g zeros(1,130)]);
Y = X .* G;
y4 = ifft(Y);

// Display output lengths
mprintf("Required length: %d\n", N);
mprintf("Method 1 length: %d\n", length(y1));
mprintf("Method 2 length: %d\n", length(y2));
mprintf("Method 3 length: %d\n", length(y3));
mprintf("Method 4 length: %d\n", length(y4));

// Compare results
err2 = max(abs(y1(1:246)-y2));
err3 = max(abs(y1-y3));
err4 = max(abs(y1-y4(1:N)));

mprintf("\nMethod 2 error: %e\n", err2);
mprintf("Method 3 error: %e\n", err3);
mprintf("Method 4 error: %e\n", err4);

// Verify the last five samples of Method 4
disp("Last five samples of Method 4:");
disp(y4(N+1:$));
