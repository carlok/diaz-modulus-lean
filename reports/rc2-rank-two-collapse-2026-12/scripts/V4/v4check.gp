\\ V4: independent exact check of the (3,7) mechanism (S2 Cor. 3 elementary form = S4 Cor. 2 in coordinates).
\\ Exact over Q. Denominators are cleared by the exact lcm (no truncated series).
default(parisize, 10^8);
\\ coefficient matrix of a list of rational functions in T over Q
cm(L) = {
  my(D = 1, P, n);
  for (i = 1, #L, D = lcm(D, denominator(L[i])));
  P = vector(#L, i, L[i]*D);
  n = 1 + vecmax(vector(#P, i, poldegree(P[i], T)));
  matrix(n, #P, r, c, polcoeff(P[c], r-1, T));
};
rk(L) = matrank(cm(L));
\\ is f in span(L)?
inspan(L, f) = (rk(concat(L, [f])) == rk(L));
\\ main check: W (5 rational functions), A (3), t a rational point
chk(w, a, t, tag) = {
  my(N = #w, aw, V, al1, al2, img, Vt, mu, Y, MY, ok1, ok2, ok3, r, Cl, kerC, M);
  aw = concat(vector(3, i, vector(N, j, a[i]*w[j])));
  V = matker(cm(aw));
  al1 = a[1]/a[3]; al2 = a[2]/a[3];
  \\ conditions on t: no pole of al1, al2, w_j; not a common zero of W
  if (subst(denominator(al1), T, t) == 0 || subst(denominator(al2), T, t) == 0, print(tag, ": bad t (pole of alpha)"); return);
  for (j = 1, N, if (subst(denominator(w[j]), T, t) == 0, print(tag, ": bad t (pole of W)"); return));
  if (vector(N, j, subst(w[j], T, t)) == vector(N, j, 0), print(tag, ": bad t (base point)"); return);
  img = matrix(N, #V, j, k, subst(al1, T, t)*V[j, k] + subst(al2, T, t)*V[N+j, k] + V[2*N+j, k]);
  ok1 = vector(#V, k, subst(sum(j = 1, N, img[j, k]*w[j]), T, t)) == vector(#V, k, 0);
  Vt = V * matker(img);
  mu = -(al1 - subst(al1, T, t))/(al2 - subst(al2, T, t));
  Y = vector(#Vt, k, sum(j = 1, N, Vt[j, k]*w[j]));
  ok2 = vector(#Vt, k, sum(j = 1, N, Vt[N+j, k]*w[j]) - mu*Y[k]) == vector(#Vt, k, 0);
  ok3 = 1; for (k = 1, #Y, if (!inspan(w, Y[k]) || !inspan(w, mu*Y[k]), ok3 = 0));
  \\ S4 form: r = (al1(t) - al1, al2(t) - al2) in R(-t); C = {(w1, w2)}; dim (C cap r^perp) >= 3
  r = [subst(al1, T, t) - al1, subst(al2, T, t) - al2];
  Cl = vector(#V, k, r[1]*sum(j = 1, N, V[j, k]*w[j]) + r[2]*sum(j = 1, N, V[N+j, k]*w[j]));
  kerC = #V - rk(Cl);
  print(tag, ": dim W = ", rk(w), ", dim A = ", rk(a), ", dim AW = ", rk(aw), ", dim V = ", #V,
        ", t = ", t, ", image in W(-t): ", ok1, ", rank V->W(-t) = ", matrank(img),
        ", dim V_t = ", #Vt, ", w2 = mu w1 on V_t: ", ok2, ", Y and mu*Y in W: ", ok3,
        ", dim Y = ", if (#Y, rk(Y), 0), ", mu constant: ", (poldegree(numerator(mu), T) == 0 && poldegree(denominator(mu), T) == 0),
        ", dim r.C = ", rk(Cl), " (in W(-t), dim 4), dim(C cap r^perp) = ", kerC);
};
\\ random invertible integer change of basis
rbasis(L, seed) = {
  my(n = #L, P);
  setrand(seed);
  until (matdet(P) != 0, P = matrix(n, n, i, j, random(11) - 5));
  vector(n, i, sum(j = 1, n, P[i, j]*L[j]));
};
print("== T1: W = (1,u,u^2,u^3,u^5)*h, A = (1,u,u^2)*g, u = (T^2+1)/(T-2) (degree 2: Q(W) != K), random bases");
u = (T^2 + 1)/(T - 2); h = (T + 3)/(T^2 + T + 1); g = 1/(T - 5);
W1 = rbasis(vector(5, i, [1, u, u^2, u^3, u^5][i]*h), 11);
A1 = rbasis(vector(3, i, [1, u, u^2][i]*g), 12);
foreach ([0, 1, 7, -3], t, chk(W1, A1, t, "T1"));
print("== T2: W = (1,T,T^2,T^3,f), f = (T^5+3T+1)/(T^2+T+7), A = (1,T,T^2)*(T-1)/(T+4), random bases");
f = (T^5 + 3*T + 1)/(T^2 + T + 7);
W2 = rbasis([1, T, T^2, T^3, f], 21);
A2 = rbasis(vector(3, i, [1, T, T^2][i]*(T - 1)/(T + 4)), 22);
foreach ([0, 2, 9], t, chk(W2, A2, t, "T2"));
print("== T3: W = (1..T^4), A = (1,T,T^2): dim AW = 7 < 8 (mechanism needs only dim AW <= 8)");
foreach ([0, 5], t, chk([1, T, T^2, T^3, T^4], [1, T, T^2], t, "T3"));
print("== T4: S10 sharpness, monomial W = (T^-4,T^-1,1,T,T^3), A = (1,T,T^3): dim AW = 9, V_t only 2-dim expected");
foreach ([1, 2], t, chk([T^-4, T^-1, 1, T, T^3], [1, T, T^3], t, "T4"));
print("== T5: rank of the 3x7 kernel module over K (T2), and 2x2 minors");
{
  my(w = W2, a = A2, aw, V, M);
  aw = concat(vector(3, i, vector(5, j, a[i]*w[j])));
  V = matker(cm(aw));
  M = matrix(3, #V, i, k, sum(j = 1, 5, V[(i-1)*5 + j, k]*w[j]));
  print("T5: rank over Q(T) of the 3x", #V, " module = ", matrank(M), "; columns Q-independent: ", matrank(V) == #V);
}
quit
