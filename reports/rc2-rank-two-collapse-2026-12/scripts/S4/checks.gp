\\ S4 exact sanity checks (gp, exact over Q).
\\ (i) (3,7) mechanism on W = <1,T,T^2,T^3,T^5>, A = <1,T,T^2> (not configuration-free).
Wb = [1, T, T^2, T^3, T^5];
\\ unknown column: w_i = sum_k x[i,k] Wb[k]; condition w1 + T w2 + T^2 w3 = 0
coefvec(p, n) = vector(n, j, polcoeff(p, j-1, T));
{
  M = matrix(8, 15);
  for (i = 1, 3, for (k = 1, 5,
     v = coefvec(T^(i-1) * Wb[k], 8);
     for (j = 1, 8, M[j, (i-1)*5 + k] = v[j])));
  Kc = matker(M);
  print("(i) dim AW = ", matrank(M), ", dim kernel (columns) = ", #Kc);
  cols = vector(#Kc, j, vector(3, i, sum(k = 1, 5, Kc[(i-1)*5 + k, j] * Wb[k])));
  \\ rank of the 3 x 7 matrix over Q(T)
  Mx = matrix(3, #Kc, i, j, cols[j][i]);
  print("    rank over Q(T) of the 3x7 matrix: ", matrank(Mx));
  for (tt = 0, 4,
    \\ predicted row lambda = (1, t, t^2): lambda.c vanishes at t for every column
    lam = [1, tt, tt^2];
    vals = vector(#Kc, j, subst(sum(i = 1, 3, lam[i] * cols[j][i]), T, tt));
    \\ kernel of c -> lambda.c (as functions)
    N = matrix(8, #Kc, a, j, polcoeff(sum(i = 1, 3, lam[i] * cols[j][i]), a-1, T));
    print("    t = ", tt, ": lambda.c(t) all zero: ", vals == vector(#Kc), ";  dim(C cap r^perp) = ", #Kc - matrank(N));
  );
}
\\ (ii) step 3 on random rows R in Q[T]^2_{<=a}: delta non-zero of degree 2a-2, partner s.
setrand(7);
{
  for (a = 2, 4,
    R = vector(4, k, [sum(j = 0, a, (random(21) - 10) * T^j), sum(j = 0, a, (random(21) - 10) * T^j)]);
    t0 = 3;
    \\ kernel of evaluation at t0
    Ev = matrix(2, 4, i, k, subst(R[k][i], T, t0));
    Kt = matker(Ev);
    rho = vector(#Kt, j, [sum(k = 1, 4, Kt[k, j] * R[k][1]), sum(k = 1, 4, Kt[k, j] * R[k][2])]);
    del = (rho[1][1] * rho[2][2] - rho[1][2] * rho[2][1]) / (T - t0)^2;
    print("(ii) a = ", a, ": dim R(-t0) = ", #Kt, ", delta = det/(T-t0)^2 has degree ", poldegree(del), " (expected 2a-2 = ", 2*a-2, "), factors: ", factor(del));
    \\ symmetric determinant Delta(t,s)/(t-s)^2 : degree check
    Ev2 = matrix(4, 4, i, k, if (i <= 2, subst(R[k][i], T, t), subst(R[k][i-2], T, s)));
    Dl = matdet(Ev2);
    q = Dl / (t - s)^2;
    print("     Delta(t,s)/(t-s)^2 polynomial: ", type(q) == "t_POL", ", degree in t: ", poldegree(q, t), " (expected 2a-2)");
  );
}
quit
