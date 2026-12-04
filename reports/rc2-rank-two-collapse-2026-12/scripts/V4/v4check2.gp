\\ V4 part 2: the elementary (3,7) mechanism at a Q-point of a 2-variable field K = Q(T,S) (Nullstellensatz form).
default(parisize, 10^8);
cm2(L) = {
  my(D = 1, P, dT, dS);
  for (i = 1, #L, D = lcm(D, denominator(L[i])));
  P = vector(#L, i, L[i]*D);
  dT = vecmax(vector(#P, i, poldegree(P[i], T))); dS = vecmax(vector(#P, i, poldegree(P[i], S)));
  matrix((dT+1)*(dS+1), #P, r, c, my(i = (r-1)\(dS+1), j = (r-1)%(dS+1)); polcoeff(polcoeff(P[c], i, T), j, S));
};
rk2(L) = matrank(cm2(L));
ev(f, t, s) = subst(subst(f, T, t), S, s);
chk2(w, a, t, s, tag) = {
  my(N = #w, aw, V, al1, al2, e1, e2, img, Vt, mu, Y, ok1, ok2, ok3);
  aw = concat(vector(3, i, vector(N, j, a[i]*w[j])));
  V = matker(cm2(aw));
  al1 = a[1]/a[3]; al2 = a[2]/a[3]; e1 = ev(al1, t, s); e2 = ev(al2, t, s);
  img = matrix(N, #V, j, k, e1*V[j, k] + e2*V[N+j, k] + V[2*N+j, k]);
  ok1 = vector(#V, k, ev(sum(j = 1, N, img[j, k]*w[j]), t, s)) == vector(#V, k, 0);
  Vt = V * matker(img);
  mu = -(al1 - e1)/(al2 - e2);
  Y = vector(#Vt, k, sum(j = 1, N, Vt[j, k]*w[j]));
  ok2 = vector(#Vt, k, sum(j = 1, N, Vt[N+j, k]*w[j]) - mu*Y[k]) == vector(#Vt, k, 0);
  ok3 = 1; for (k = 1, #Y, if (rk2(concat(w, [Y[k]])) > N || rk2(concat(w, [mu*Y[k]])) > N, ok3 = 0));
  print(tag, ": dim W = ", rk2(w), ", dim A = ", rk2(a), ", dim AW = ", rk2(aw), ", dim V = ", #V,
        ", point = (", t, ",", s, "), ev(W) != 0: ", vector(N, j, ev(w[j], t, s)) != vector(N, j, 0),
        ", image in ker ev: ", ok1, ", dim V_t = ", #Vt, ", w2 = mu w1: ", ok2, ", Y, mu*Y in W: ", ok3,
        ", dim Y = ", rk2(Y), ", mu = ", mu);
};
rbasis(L, seed) = { my(n = #L, P); setrand(seed); until (matdet(P) != 0, P = matrix(n, n, i, j, random(11) - 5));
  vector(n, i, sum(j = 1, n, P[i, j]*L[j])); };
u = T + S^2; h = (S + 1)/(T - S); g = 1/(T*S + 1);
W = rbasis(vector(5, i, [1, u, u^2, u^3, u^5][i]*h), 31);
A = rbasis([1, T, S]*0 + vector(3, i, [1, u, u^2][i]*g), 32);
chk2(W, A, 2, 3, "K=Q(T,S) #1");
chk2(W, A, -1, 5, "K=Q(T,S) #2");
quit
