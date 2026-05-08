m = 1.2;
b = 2.2;
k = 20;

s = tf('s');
G = 1/(m*s^2 + b*s + k)
 
z = zero(G)
p = pole(G)

figure;
pzmap(G);
grid on;
title('Pole-Zero Map of MKS-3 System');