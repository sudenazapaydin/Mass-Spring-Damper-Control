t = out.simout1.Time;
y = out.simout1.Data;

yss = y(end);              % PID'siz sistemin kendi kalıcı değeri
infoNoPID_self = stepinfo(y, t, yss);   % tr, tp, ts, Mp vs. bu yss'ye göre

% Eğer "kendi içinde ess" istersen (kendi yss'sine göre):
essNoPID_self = abs(yss - y(end));      % pratikte ~0 çıkar

% Eğer "referansa göre ess" istersen (ödevin asıl ess'i bu):
r = 0.05;
essNoPID_ref = abs(r - yss);

yss, infoNoPID_self, essNoPID_self, essNoPID_ref