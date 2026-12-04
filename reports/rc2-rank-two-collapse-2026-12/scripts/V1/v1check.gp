default(breakloop, 0);
\\ V1: independent exact tests of S2's key lemmas (gp, exact over Q and number fields).
default(parisize, 10^8);
cf(f, n) = vector(n, i, polcoeff(f, i-1, T));
span(L, D, n) = matrank(matrix(n, #L, r, c, polcoeff(D*L[c], r-1, T)));

\\ ---------- T1: Corollary 3, elementary form, on a NON-birational W (W in Q(s), s of degree 2) ----------
print("== T1: W = h*(1,s,s^2,s^3,s^5), s = (T^2+1)/(T-3), h = 1/(T+5); A = T*(1,s,s^2)");
{
s = (T^2+1)/(T-3); h = 1/(T+5);
w = [1, s, s^2, s^3, s^5]*h; a = [1, s, s^2]*T; N = 5;
D = (T-3)^7*(T+5); n = 40;
aw = concat(vector(3, i, vector(N, j, a[i]*w[j])));
Mx = matrix(n, 3*N, r, c, polcoeff(D*aw[c], r-1, T));
print("dim W = ", span(w, D, n), ", dim A = ", span(a, D, n), ", dim AW = ", matrank(Mx));
V = matker(Mx); print("dim V = ", #V);
al1 = a[1]/a[3]; al2 = a[2]/a[3];
foreach([0, 1, -2, 7, 1/3], t,
  img = matrix(N, #V, j, k, subst(al1,T,t)*V[j,k] + subst(al2,T,t)*V[N+j,k] + V[2*N+j,k]);
  van = vector(#V, k, subst(sum(j=1,N,img[j,k]*w[j]), T, t));
  Vt = V*matker(img);
  mu = -(al1 - subst(al1,T,t))/(al2 - subst(al2,T,t));
  Y = vector(#Vt, k, sum(j=1,N,Vt[j,k]*w[j]));
  okmu = vector(#Vt, k, sum(j=1,N,Vt[N+j,k]*w[j]) - mu*Y[k]) == vector(#Vt,k,0);
  inW = span(concat(w, Y), D, n) == 5;
  muinW = span(concat(w, mu*Y), D*denominator(mu)^0, n);
  print("t = ", t, ": image in W(-t): ", van == vector(#V,k,0), ", rank image = ", matrank(img),
        ", dim V_t = ", #Vt, ", w2 = mu*w1: ", okmu, ", Y in W: ", inW, ", dim(W + mu*Y) = ", muinW,
        ", dim Y = ", span(Y, D, n), ", mu nonconstant: ", poldegree(numerator(mu)) + poldegree(denominator(mu)) > 0,
        ", mu = ", mu));
}

\\ ---------- T2: Step 4 with an unbalanced split type O(3)+O(2) (e = 5, e-2 = 3) ----------
print("== T2: Step 4, R random 4-dim in {(f + gT, g): deg f <= 3, deg g <= 2}  (O(3)+O(2))");
setrand(20261204);
rnd() = random(19) - 9;
{
R = vector(4, i, my(f = sum(k=0,3, rnd()*T^k), g = sum(k=0,2, rnd()*T^k)); [f + g*T, g]);
\\ e = degree of det 𝒪R: max degree of det(r,r') over pairs
print("degrees of det(r_i,r_j): ", vector(6, m, my(ij=[[1,2],[1,3],[1,4],[2,3],[2,4],[3,4]][m]); poldegree(R[ij[1]][1]*R[ij[2]][2]-R[ij[1]][2]*R[ij[2]][1])));
foreach([0, 4, -1], t,
  ev = matrix(2, 4, i, k, subst(R[k][i], T, t));
  if (matrank(ev) < 2, print("t = ", t, " evaluation rank < 2, skip"); next);
  K = matker(ev);   \\ R(-t), dim 2
  r1 = sum(k=1,4, K[k,1]*R[k]); r2 = sum(k=1,4, K[k,2]*R[k]);
  dl = r1[1]*r2[2] - r1[2]*r2[1];
  q = dl/(T - t)^2;
  print("t = ", t, ": dim R(-t) = ", #K, ", delta = (T-t)^2 * q, q polynomial: ", type(q) == "t_POL",
        ", deg q = ", poldegree(q), " (e - 2 = 3), factors of q: ", factor(q)[,1]~);
  fa = factor(q)[,1];
  for (m = 1, #fa,
    P = subst(fa[m], T, x);
    tt = Mod(x, P);           \\ a root t'' of this factor
    F = [subst(r1[1],T,tt), subst(r2[1],T,tt); subst(r1[2],T,tt), subst(r2[2],T,tt)];
    kk = matker(F);
    r0 = kk[1,1]*r1 + kk[2,1]*r2;
    evR = matrix(2,4,i,k, subst(R[k][i], T, tt));
    print("   root of ", fa[m], ": kernel dim = ", #kk, ", r0(t) = ", subst(r0,T,t), ", r0(t'') = ", subst(r0,T,tt) == [0,0],
          ", eval rank of R at t'' = ", matrank(evR))));
}

\\ ---------- T3: why Step 6 is needed: W in Q(T^2), Step 4 may give t'' = -t ----------
print("== T3: R = T*R'(T^2), R' random 4-dim in Q[s]^2_{<=2}; C = C'(T^2)/T: products in Q(T^2)");
{
Rp = vector(4, i, [sum(k=0,2, rnd()*T^(2*k)), sum(k=0,2, rnd()*T^(2*k))]);
Cp = vector(5, i, [sum(k=0,3, rnd()*T^(2*k)), sum(k=0,3, rnd()*T^(2*k))]);
R = T*Rp; C = Cp/T;
Wl = concat(vector(4, i, vector(5, j, R[i]*C[j]~)));
print("all r.c even in T (in F = Q(T^2)): ", Wl == apply(f -> subst(f, T, -T), Wl));
print("dim W = span(R.C) = ", span(Wl, T^2, 40), "  (Theorem 2 predicts >= l - beta + 2 = 6 if beta = 1)");
t = 3;
ev = matrix(2, 4, i, k, subst(R[k][i], T, t)); K = matker(ev);
r1 = sum(k=1,4, K[k,1]*R[k]); r2 = sum(k=1,4, K[k,2]*R[k]);
print("every r in R(-3) also vanishes at -3: ", subst(r1,T,-3) == [0,0] && subst(r2,T,-3) == [0,0]);
dl = r1[1]*r2[2] - r1[2]*r2[1];
print("delta = det(r1,r2) factors: ", factor(dl));
w0 = Wl[1];
print("W(-3) = W(-3-(-3)) for W in Q(T^2): an element vanishing at 3 vanishes at -3 (illustration: w(3) = w(-3) for all w): ",
      vector(#Wl, k, subst(Wl[k],T,3) - subst(Wl[k],T,-3)) == vector(#Wl,k,0));
}
\q
