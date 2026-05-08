m=1.2; b=2.2; k=20;
s=tf('s');  G=1/(m*s^2+b*s+k);

A=[-1.8333 -16.6667; 1 0];
B=[1;0];  C=[0 0.8333];  D=0;
sys_ss=ss(A,B,C,D)

figure; step(G,sys_ss); grid on;
legend('Transfer Fonksiyonu','Durum Uzayı','Location','best');


exportgraphics(gcf,'MKS3_SS_step.png','Resolution',300);
