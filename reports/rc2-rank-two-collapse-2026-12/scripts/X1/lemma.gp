\\ X1 (CARD32): exact checks for the divisor lemma on W' = T^4 W_{a,b}, family A, D = 8.
\\ a, b stay symbolic throughout (so every kappa = ab, including a = b = 0 by inspection of the matrices).
\\ W' = span(1+bT^2, T^3, T^4, T^5, T^8+aT^6) inside H^0(O(8)) = Q[T]_{<=8}.

Wp = [1+b*T^2, T^3, T^4, T^5, T^8+a*T^6];
cv(h) = vector(9, k, polcoeff(h, k-1, T));
\\ the four functionals cutting out W': h1, h7, h2 - b*h0, h6 - a*h8
lam(h) = my(v = cv(h)); [v[2], v[8], v[3] - b*v[1], v[7] - a*v[9]];

print("== 0. W' = ker(lam) ==");
for(i = 1, 5, if(lam(Wp[i]) != [0,0,0,0], error("lam does not vanish on W'")));
L = matrix(4, 9, i, k, lam(T^(k-1))[i]);
print("rank of lam (over Q(a,b)) = ", matrank(L), "   rank of W' basis = ", matrank(matrix(5, 9, i, k, cv(Wp[i])[k])));
\\ rank of lam is 4 for every (a,b): columns T^1, T^7, T^2, T^6 give the identity
print("lam on T^1,T^7,T^2,T^6 = ", matrix(4,4,i,j, L[i, [2,8,3,7][j]]));

\\ M_f : H^0(O(8-k)) -> H^0(O(8))/W' (coordinates lam), p -> f*p, for f in H^0(O(k)).
\\ dim W'(-Z(f)) = dim ker M_f = (9-k) - rank M_f.
Mf(f, k) = matrix(4, 9-k, i, j, lam(f*T^(j-1))[i]);
fk(k) = sum(i = 0, k, eval(Str("f", i))*T^i);

minors2(M) = {
  my(r = #M~, c = #M, L = List());
  for(i1 = 1, r, for(i2 = i1+1, r, for(j1 = 1, c, for(j2 = j1+1, c,
    listput(L, M[i1,j1]*M[i2,j2] - M[i1,j2]*M[i2,j1])))));
  Vec(L);
}
hasminor(M, g) = { my(V = minors2(M)); for(i = 1, #V, if(V[i] == g || V[i] == -g, return(1))); 0; }

print("\n== 1. degree 4: rank M_f >= 2 for every f != 0, i.e. every Z of degree 4 imposes >= 2 conditions ==");
f = fk(4); M4 = Mf(f, 4);
print("M_f (k=4), rows lam1..lam4, columns p = 1,T,..,T^4:"); printp(M4);
\\ radical chain: f0^2 in I2; then f4^2 in I2|f0=0; then f1^2; then f3^2; then f2^2.
c1 = hasminor(M4, f0^2);
M = subst(M4, f0, 0); c2 = hasminor(M, f4^2);
M = subst(M, f4, 0); c3 = hasminor(M, f1^2);
M = subst(M, f1, 0); c4 = hasminor(M, f3^2);
M = subst(M, f3, 0); c5 = hasminor(M, f2^2);
print("chain f0^2, f4^2|f0=0, f1^2|f0=f4=0, f3^2|.., f2^2|.. are 2x2 minors: ", [c1,c2,c3,c4,c5]);
if(c1*c2*c3*c4*c5 != 1, error("degree-4 lemma chain failed"));
print("generic rank (k=4) = ", matrank(M4));

print("\n== 2. degree 3: rank M_f <= 2 (dim W'(-Z) >= 4) iff f in Q*1 or Q*T^3 ==");
f = fk(3); M3 = Mf(f, 3);
print("M_f (k=3), columns p = 1,..,T^5:"); printp(M3);
\\ block structure: rows 1,3 live on columns 1..3, rows 2,4 on columns 4..6
blk = 1; for(j = 4, 6, if(M3[1,j] != 0 || M3[3,j] != 0, blk = 0)); for(j = 1, 3, if(M3[2,j] != 0 || M3[4,j] != 0, blk = 0));
print("block diagonal (rows {1,3} x cols 1..3, rows {2,4} x cols 4..6): ", blk);
B1 = matrix(2, 3, i, j, M3[[1,3][i], j]); B2 = matrix(2, 3, i, j, M3[[2,4][i], j+3]);
print("B1 = ", B1, "   B2 = ", B2);
\\ rank B1 = 2 if f0 != 0 (minor f0^2) or f1 != 0 (minor f1^2 when f0 = 0); rank B1 >= 1 if f2 != 0.
print("B1: minor f0^2 present: ", hasminor(B1, f0^2), "; f1^2 present at f0=0: ", hasminor(subst(B1,f0,0), f1^2), "; B1 at f0=f1=0 = ", subst(subst(B1,f0,0),f1,0));
print("B2: minor f3^2 present: ", hasminor(B2, f3^2), "; f2^2 present at f3=0: ", hasminor(subst(B2,f3,0), f2^2), "; B2 at f2=f3=0 = ", subst(subst(B2,f2,0),f3,0));
print("rank M_1 = ", matrank(Mf(1,3)), "  rank M_{T^3} = ", matrank(Mf(T^3,3)), "  rank M_T = ", matrank(Mf(T,3)), "  rank M_{T^2} = ", matrank(Mf(T^2,3)), "  rank M_{1+T^3} = ", matrank(Mf(1+T^3,3)));
U1 = matker(Mf(1,3)); U3 = matker(Mf(T^3,3));
print("U_1 = (W' : 1) in H^0(O(5)), dim ", #U1, ": ", vector(#U1, i, sum(j=1,6,U1[j,i]*T^(j-1))));
print("U_{T^3} = (W' : T^3) in H^0(O(5)), dim ", #U3, ": ", vector(#U3, i, sum(j=1,6,U3[j,i]*T^(j-1))));

print("\n== 3. degree 5 (rows q in H^0(O(5)) with q*H^0(O(3)) in W'): rank M_q (k=5) generic and chain ==");
f = fk(5); M5 = Mf(f, 5); printp(M5);
\\ q*H^0(O(3)) in W' means M_q = 0 (all 4 columns), impossible for q != 0 by monotonicity from section 1;
\\ direct check: entries of M5 include f0, f5 (so M5 = 0 forces f0=f5=0), then f1, f4, then f2,f3.
print("entries of M_q (k=5): ", Set(concat(Vec(M5))));

print("\n== 4. degree 4 rows (type (4,4)): M_q = 0 or rank <= 1 impossible: covered by section 1 ==");
print("done");
quit;
