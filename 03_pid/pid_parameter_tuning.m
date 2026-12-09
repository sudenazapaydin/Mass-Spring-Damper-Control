r = 0.05;   % referans (5 cm)

infoPID = stepinfo(out.simout.Data, out.simout.Time, r);
infoNoPID = stepinfo(out.simout1.Data, out.simout1.Time, r);

essPID = abs(r - out.simout.Data(end));
essNoPID = abs(r - out.simout1.Data(end));

infoPID
infoNoPID
essPID
essNoPID
