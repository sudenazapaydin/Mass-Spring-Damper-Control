A = [-1.8333 -16.6667; 1 0];
B = [1; 0];
C = [0 0.8333];

Mc = ctrb(A,B)
Mo = obsv(A,C)

rank_Mc = rank(Mc)
rank_Mo = rank(Mo)

n = size(A,1);
kontrol_edilebilir = (rank_Mc == n)
gozlenebilir = (rank_Mo == n)