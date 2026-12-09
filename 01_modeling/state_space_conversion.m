m = 1.2; b = 2.2; k = 20;

num = 1;
den = [m b k];

[A,B,C,D] = tf2ss(num,den);

A, B, C, D
