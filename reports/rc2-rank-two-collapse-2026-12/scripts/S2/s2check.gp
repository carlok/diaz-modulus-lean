\\ S2 exact illustrations (gp, exact over Q). 
\\ Part 1: Corollary 3 mechanism. W, A with dim AW = 8; V = ker(W^3 -> AW); at t, V_t and a 2x3 configuration.
coef(f, n) = vector(n, i, polcoeff(f, i-1, T));
check37(w, a, t) = {
  my(den, N = #w, ws, aw, dimAW, M, V, Vt, al1, al2, mu, Y, ok, img, K2, n);
  \\ clear denominators: multiply everything by T^k so that all are polynomials
  den = T^20*(T^2+1);
  aw = concat(vector(3, i, vector(N, j, a[i]*w[j]*den)));
  n = 40;
  M = matrix(n, 3*N, r, c, polcoeff(aw[c], r-1, T));
  dimAW = matrank(M);
  V = matker(M);  \\ columns: coefficient vectors (c_{ij}), w_i = sum_j c_{ij} w_j
  print("dim W = ", N, ", dim AW = ", dimAW, ", dim V = ", #V);
  al1 = a[1]/a[3]; al2 = a[2]/a[3];
  \\ map V -> W: al1(t) w1 + al2(t) w2 + w3, as coefficient vector in basis w
  img = matrix(N, #V, j, k, subst(al1, T, t)*V[j, k] + subst(al2, T, t)*V[N+j, k] + V[2*N+j, k]);
  \\ check image lies in W(-t): every image element vanishes at t
  ok = vector(#V, k, subst(sum(j=1,N, img[j,k]*w[j]), T, t));
  print("image vanishes at t: ", ok == vector(#V, k, 0), ";  dim image = ", matrank(img));
  Vt = V * matker(img);
  print("dim V_t = ", #Vt);
  mu = -(al1 - subst(al1, T, t))/(al2 - subst(al2, T, t));
  print("mu = ", mu);
  Y = vector(#Vt, k, sum(j=1, N, Vt[j,k]*w[j]));
  \\ check w2 = mu*w1 on V_t and that Y, mu*Y lie in W
  print("w2 == mu*w1 on V_t: ", vector(#Vt, k, sum(j=1,N,Vt[N+j,k]*w[j]) - mu*Y[k]) == vector(#Vt,k,0));
  K2 = matrix(n, N + #Vt, r, c, polcoeff(den*if(c <= N, w[c], Y[c-N]), r-1, T));
  print("dim span(W, Y) = ", matrank(K2), "  (= ", N, " means Y in W)");
  K2 = matrix(n, N + #Vt, r, c, polcoeff(den*if(c <= N, w[c], mu*Y[c-N]), r-1, T));
  print("dim span(W, mu*Y) = ", matrank(K2), ";  dim Y = ", matrank(matrix(n, #Vt, r, c, polcoeff(den*Y[c], r-1, T))));
};
print("== Example 1: W = (1,T,T^2,T^3,T^5), A = (1,T,T^2), t = 1");
check37([1, T, T^2, T^3, T^5], [1, T, T^2], 1);
print("== Example 2: W = (1,T,T^3,T^4,T^5), A = (1,T,T^2), t = 3");
check37([1, T, T^3, T^4, T^5], [1, T, T^2], 3);
print("== Example 3: W = (1,T,T^2,T^3,T^5)*(T+2)/(T^2+1), A = (1, T+1, 1/T), t = 2");
check37(vector(5, i, [1,T,T^2,T^3,T^5][i]*(T+2)/(T^2+1)), [1, T+1, 1/T], 2);

\\ Part 2: Step 4. Random R in H^0(O(2)+O(2)) (4-dim), t = 0: R_t, determinant delta of degree e-2 = 2 after
\\ removing (T-t)^2, a zero t'', and r0 vanishing at t and t''.
setrand(7);
step4(t) = {
  my(R, ev, Rt, r, rp, dl, f, roots, tt, nf, P);
  R = vector(4, i, [sum(k=0,2, (random(21)-10)*T^k), sum(k=0,2, (random(21)-10)*T^k)]);
  ev = matrix(2, 4, s, i, subst(R[i][s], T, t));
  Rt = matker(ev);
  r = sum(i=1,4, Rt[i,1]*R[i]); rp = sum(i=1,4, Rt[i,2]*R[i]);
  dl = r[1]*rp[2] - r[2]*rp[1];
  print("R = ", R);
  print("det(r, r') = ", factor(dl), "  (deg as section of O(4): 4; (T-t)^2 divides: ", dl % (T-t)^2 == 0, ")");
  f = dl / (T-t)^2;
  \\ work in the splitting field of an irreducible factor of f
  P = factor(f)[1,1]; if (poldegree(P) == 0, P = factor(f)[2,1]);
  print("factor used for t'': ", P);
  tt = Mod(y, subst(P, T, y));
  \\ fibre map at t'' of (lambda, mu) -> lambda r + mu r' (divided by (T-t), which is nonzero at t'' if t'' != t)
  nf = matrix(2, 2, s, k, subst(if(k==1, r[s], rp[s]), T, tt));
  my(ker = matker(nf));
  print("kernel dim at t'': ", #ker);
  my(lam = ker[1,1], mm = ker[2,1], r0 = [lam*r[1] + mm*rp[1], lam*r[2] + mm*rp[2]]);
  print("r0(t) = ", [subst(r0[1], T, t), subst(r0[2], T, t)], ";  r0(t'') = ", [subst(lift(r0[1]), T, tt), subst(lift(r0[2]), T, tt)]);
};
print("== Step 4, random R, t = 0"); step4(0);
print("== Step 4, random R, t = 5"); step4(5);
quit
