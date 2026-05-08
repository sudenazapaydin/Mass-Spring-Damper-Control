clc; clear;

% MKS-3 parametreleri
m = 1.2;
b = 2.2;
k = 20;

% Transfer fonksiyonu
s = tf('s');
G = 1/(m*s^2 + b*s + k);

% Step cevabı
[y,t] = step(G);
yss = y(end);

% Teorik parametreler
wn = sqrt(k/m);
zeta = b/(2*sqrt(k*m));
wd = wn*sqrt(1 - zeta^2);

tr = 1.8/wd;
tp = pi/wd;
Mp = exp((-zeta*pi)/sqrt(1-zeta^2))*100;
ts = 4/(zeta*wn);

% Tepe noktası
[ypeak, idx] = max(y);
tpeak = t(idx);

% Grafik
figure;
plot(t,y,'b','LineWidth',1.5); grid on; hold on
xlabel('Zaman (s)');
ylabel('Yer değiştirme x(t)');
title('MKS-3 Birim Basamak Yanıtı (Geçici Rejim İşaretlemeli)');

% Son değer ve %2 bandı
plot(t, yss*ones(size(t)), 'k:');
plot(t, 1.02*yss*ones(size(t)), 'r--');
plot(t, 0.98*yss*ones(size(t)), 'r--');

% Tepe noktası işareti
plot(tpeak, ypeak, 'ro', 'MarkerSize',8, 'LineWidth',2);
text(tpeak, ypeak, sprintf('  t_p = %.2f s\n  M_p = %.1f %%', tp, Mp));

% Yükselme süresi yazısı
text(tr, 0.03, sprintf('t_r = %.2f s', tr));

% Oturma süresi dik çizgi ve yazı
xline(ts, 'k-.', 'LineWidth',1);
text(ts+0.1, yss-0.015, sprintf('t_s = %.2f s', ts), ...
     'FontSize',10, 'BackgroundColor','w');

% Kaydet (300 dpi)
exportgraphics(gcf,'MKS3_2_4_step_isaretli.png','Resolution',300);
