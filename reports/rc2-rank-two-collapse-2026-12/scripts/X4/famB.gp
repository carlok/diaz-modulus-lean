\\ X4: family B (k = 0, m = 3), rho = 1, exact over Q(i). Checks the inputs of the proof in pieces/X4.md.
\\ T is the variable. Points b_k = 1/conj(a_k).
cvec(h, n) = vector(n + 1, i, polcoeff(h, i - 1, 'T));
evm(L, pts) = matrix(#pts, #L, i, j, subst(L[j], 'T, pts[i]));

check(A) = {
  my(B = vector(#A, k, 1 / conj(A[k])), pts, Pa, Pb, P, v, Wp, Wq, M9, Vb, Va, mu, nu, cond, K, ok = 1);
  print("zero set S_a = ", A, "   S_b = ", B);
  pts = concat(concat(A, B), [0]);
  for (i = 1, #pts, for (j = i + 1, #pts, if (pts[i] == pts[j], ok = 0; print("  COINCIDENT POINTS ", i, " ", j))));
  print("  seven points 0, S_a, S_b pairwise distinct: ", ok);
  Pa = prod(k = 1, 3, 'T - A[k]); Pb = prod(k = 1, 3, 'T - B[k]); P = 'T * Pa * Pb; v = Pa / Pb;
  Wq = [P, 'T * P, P / 'T, P * v, P / v];
  for (j = 1, 5, if (type(Wq[j]) != "t_POL", print("  NOT A POLYNOMIAL: ", j)));
  Wp = [P, 'T * P, Pa * Pb, 'T * Pa^2, 'T * Pb^2];
  print("  P*W = span(P, TP, PaPb, T Pa^2, T Pb^2): ", Wq == Wp);
  M9 = matrix(9, 5, i, j, polcoeff(Wp[j], i - 1, 'T));
  print("  max degree ", vecmax(vector(5, j, poldegree(Wp[j]))), ";  dim P*W = ", matrank(M9));
  Vb = evm(Wp, B); Va = evm(Wp, A);
  print("  rank of values at S_b: ", matrank(Vb), ";  at S_a: ", matrank(Va));
  mu = vector(3, k, subst('T * Pa^2, 'T, B[k])); nu = vector(3, k, subst('T * Pb^2, 'T, A[k]));
  print("  all mu_k != 0: ", prod(k = 1, 3, mu[k] != 0), ";  all nu_k != 0: ", prod(k = 1, 3, nu[k] != 0));
  \\ the four proportionality conditions on Q[T]_{<=8}, as linear forms on coefficient vectors
  cond = matrix(4, 9, r, i, my(e = i - 1);
     if (r == 1, B[1]^e * mu[2] - B[2]^e * mu[1],
     if (r == 2, B[1]^e * mu[3] - B[3]^e * mu[1],
     if (r == 3, A[1]^e * nu[2] - A[2]^e * nu[1],
                 A[1]^e * nu[3] - A[3]^e * nu[1]))));
  K = matker(cond);
  print("  dim of the subspace cut out by the 4 conditions: ", #K, ";  contains P*W: ", matrank(cond * M9) == 0,
        ";  equal: ", matrank(concat(K, M9)) == 5);
  \\ Step 2 at the level of W: an element of P*W vanishing at one b_k (a_k) vanishes on all of S_b (S_a)
  for (k = 1, 3,
    my(Kb = matker(Mat(Vb[k, ])), Ka = matker(Mat(Va[k, ])));
    print("  k = ", k, ": ker ev_{b_k} on P*W kills all S_b: ", matrank(Vb * Kb) == 0,
          ";  ker ev_{a_k} kills all S_a: ", matrank(Va * Ka) == 0));
  [A, B]
};

\\ h^0 of O(n)(-S) on P^1, computed as the kernel of evaluation on polynomials of degree <= n
h0(n, S) = if (n < 0, 0, if (#S == 0, n + 1, #matker(matrix(#S, n + 1, i, j, S[i]^(j - 1)))));

types(A, B) = {
  my(S6 = concat(A, B));
  print("per splitting type (alpha, beta): h0 F*(2) = h0 F*(Delta - S_a - S_b) | h0 F(-S_a-S_b) | h0 F*(Delta - S_a) = (first, second summand)");
  for (al = 3, 6, for (be = 3, al,
    my(a1 = h0(8 - al, S6) + h0(8 - be, S6), a2 = h0(al, S6) + h0(be, S6), a3 = h0(8 - al, A), a4 = h0(8 - be, A));
    print("  (", al, ",", be, "): ", a1, " | ", a2, " | (", a3, ", ", a4, ")")));
};

print("=== zero set {2, 3, 5} ===");
r1 = check([2, 3, 5]);
types(r1[1], r1[2]);
print("=== zero set {2+i, 3, -1/2+i/3} ===");
r2 = check([2 + I, 3, -1/2 + I/3]);
types(r2[1], r2[2]);
quit;
