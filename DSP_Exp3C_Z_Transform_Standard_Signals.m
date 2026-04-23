% MATLAB program to find Z-transform of standard signals

clc;
clear;
close all;

syms n z a w

disp('Z-TRANSFORM OF STANDARD SIGNALS')
disp('--------------------------------')

% 1) Unit impulse delta(n)
x1 = kroneckerDelta(n);
X1 = ztrans(x1,n,z);
disp('1) Signal x(n) = delta(n)')
disp(X1)

% 2) Unit step u(n)
x2 = 1;
X2 = ztrans(x2,n,z);
disp('2) Signal x(n) = u(n)')
disp(X2)

% 3) Exponential signal a^n
a = 0.5;
x3 = a^n;
X3 = ztrans(x3,n,z);
disp('3) Signal x(n) = a^n')
disp(X3)

% 4) Ramp signal n
x4 = n;
X4 = ztrans(x4,n,z);
disp('4) Signal x(n) = n')
disp(X4)

% 5) n*a^n
x5 = n*a^n;
X5 = ztrans(x5,n,z);
disp('5) Signal x(n) = n*a^n')
disp(X5)

% 6) Quadratic signal n^2
x6 = n^2;
X6 = ztrans(x6,n,z);
disp('6) Signal x(n) = n^2')
disp(X6)

% 7) Sinusoidal signal sin(wn)
x7 = sin(w*n);
X7 = ztrans(x7,n,z);
disp('7) Signal x(n) = sin(w*n)')
disp(X7)

% 8) Cosine signal cos(wn)
x8 = cos(w*n);
X8 = ztrans(x8,n,z);
disp('8) Signal x(n) = cos(w*n)')
disp(X8)