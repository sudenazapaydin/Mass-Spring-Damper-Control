m = 1.2;
b = 2.2;
k = 20;

s = tf('s');
G = 1/(m*s^2 + b*s + k);

figure;
step(G);
grid on;
title('MKS-3 Birim Basamak Yanıtı');
xlabel('Zaman (s)');
ylabel('Yer değiştirme x(t)');

exportgraphics(gcf,'MKS3_step.png','Resolution',300);