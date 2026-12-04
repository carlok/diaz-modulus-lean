\\ X2 lin.gp: family A, a = 1, b = k (kappa), W' = x^4 W = span(1+k x^2, x^3, x^4, x^5, x^6+x^8).
\\ (4,5) types (5,4) and (5,5): linear systems p*B(g) + A(p)*g in W' (see pieces/X2.md §2).
L(P) = [polcoef(P,1,x), polcoef(P,7,x), polcoef(P,6,x)-polcoef(P,8,x), polcoef(P,2,x)-k*polcoef(P,0,x)]~;
build(Pb, dA, Gb, dB) = {
  my(nA = #Pb*(dA+1), nB = #Gb*(dB+1), n = nA+nB, M = matrix(4*#Pb*#Gb, n));
  for(c=1, n,
    my(u = vector(n, t, t==c), Ai, Bj, row=0, v);
    for(i=1,#Pb, Ai = sum(m=0,dA, u[(i-1)*(dA+1)+m+1]*x^m);
      for(j=1,#Gb, Bj = sum(m=0,dB, u[nA+(j-1)*(dB+1)+m+1]*x^m);
        v = L(Pb[i]*Bj + Ai*Gb[j]);
        for(e=1,4, row++; M[row,c] = v[e]))));
  M;
}
\\ vector of unknowns from lists of polynomials
tovec(Al, dA, Bl, dB) = concat(concat(vector(#Al,i, vector(dA+1,m, polcoef(Al[i],m-1,x)))), concat(vector(#Bl,j, vector(dB+1,m, polcoef(Bl[j],m-1,x)))))~;
\\ trivial solutions: gauge x^e (e <= ge), row shift by q0 (if q0 != 0), column shift by h (if h != 0)
triv(Pb, dA, Gb, dB, ge, q0, h) = {
  my(V = List());
  for(e=0, ge, listput(V, tovec(vector(#Pb,i,-x^e*Pb[i]), dA, vector(#Gb,j,x^e*Gb[j]), dB)));
  if(q0, for(i=1,#Pb, listput(V, tovec(vector(#Pb,t,if(t==i,q0,0)), dA, vector(#Gb,j,0), dB))));
  if(h, for(j=1,#Gb, listput(V, tovec(vector(#Pb,i,0), dA, vector(#Gb,t,if(t==j,h,0)), dB))));
  Mat(Vec(V));
}
run(name, Pb, dA, Gb, dB, ge, q0, h) = {
  my(M = build(Pb,dA,Gb,dB), S = matker(M), Tr = triv(Pb,dA,Gb,dB,ge,q0,h));
  print(name, ": unknowns ", #M, ", eqs ", #M~, ", rank(M) over Q(k) = ", matrank(M),
        ", dim S = ", #S, ", rank(triv) = ", matrank(Tr), ", M*triv == 0: ", M*Tr == 0,
        ", rank(S|triv) = ", matrank(concat(S,Tr)));
  [M, S, Tr];
}
W5 = [1+k*x^2, x^3, x^4, x^5];
GB = [1, x, x^2, x^3+x^5];
R54 = run("(5,4)", [1,x,x^2,x^3], 4, [1,x,x^2,x^3,x^4], 5, 1, 0, 0);
R55A3 = run("(5,5) A k=3", [1,x,x^2], 3, W5, 5, 0, 1, x^3);
R55A2 = run("(5,5) A k=2", [x,x^2,x^3], 3, W5, 5, 0, 1, x^2);
R55B3 = run("(5,5) B k=3", [1,x,x^2], 3, GB, 5, 0, x^3, x^3);
R55B2 = run("(5,5) B k=2", [x,x^2,x^3], 3, GB, 5, 0, x^3, x^2);
\\ exceptional kappa: Smith form over Q[k]
{
  foreach([["(5,4)",R54],["(5,5)A3",R55A3],["(5,5)A2",R55A2],["(5,5)B3",R55B3],["(5,5)B2",R55B2]], z,
    my(MM = z[2][1], d = matsnf(concat(MM, matrix(#MM~, #MM~-#MM))), nz = select(t->t!=0, d));
    print(z[1], ": nonzero elementary divisors ", #nz, "; their product factors: ", factor(vecprod(nz))));
}
\\ spot checks at kappa = 1, 100, 400, 7: rank of M specialised
{
  foreach([1,100,400,7], kv,
    print("kappa=",kv,": ranks ", [matrank(substvec(z[1],[k],[kv])) | z <- [R54,R55A3,R55A2,R55B3,R55B2]]));
}
\\ certificate independent of matsnf: two maximal-rank minors (pivots chosen at kappa = 3 and kappa = -2) and their gcd
{
  foreach([["(5,4)",R54],["(5,5)A3",R55A3],["(5,5)A2",R55A2],["(5,5)B3",R55B3],["(5,5)B2",R55B2]], z,
    my(M = z[2][1], D = List());
    foreach([3,-2], kv, my(ix = matindexrank(substvec(M,[k],[kv])));
      listput(D, matdet(vecextract(M, ix[1], ix[2]))));
    print(z[1], ": minor1 = ", factor(D[1]), " ; gcd(minor1, minor2) = ", gcd(D[1], D[2])));
}
