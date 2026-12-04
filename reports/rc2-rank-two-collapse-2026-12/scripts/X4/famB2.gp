\\ X4: repeated zeros, family B (k = 0, m = 3), rho = 1, exact over Q(i).
\\ Jet version of Step 0: for h in W, the jets of P*h along the zero divisor Z_a of v (and pole divisor Z_b)
\\ are proportional to a fixed vector whose entries at order 0 are non-zero.
jets(L, pt, m) = matrix(m, #L, i, j, subst(deriv_n(L[j], i - 1), 'T, pt));
deriv_n(f, n) = my(g = f); for (i = 1, n, g = deriv(g, 'T)); g;

check2(A) = {
  my(B = vector(#A, k, 1 / conj(A[k])), Pa, Pb, P, v, Wp, M9, ua, ub, Ja, Jb, ok);
  print("zero divisor Z_a = ", A, "   Z_b = ", B);
  Pa = prod(k = 1, 3, 'T - A[k]); Pb = prod(k = 1, 3, 'T - B[k]); P = 'T * Pa * Pb; v = Pa / Pb;
  Wp = [P, 'T * P, P / 'T, P * v, P / v];
  print("  all P*W polynomial of degree <= 8: ", prod(j = 1, 5, type(Wp[j]) == "t_POL" && poldegree(Wp[j]) <= 8));
  M9 = matrix(9, 5, i, j, polcoeff(Wp[j], i - 1, 'T));
  print("  dim P*W = ", matrank(M9));
  ua = Set(A); ub = Set(B);
  print("  supports disjoint, non-zero: ", #setintersect(ua, ub) == 0 && !setsearch(ua, 0) && !setsearch(ub, 0));
  \\ stack the jets: at each distinct point, orders 0 .. mult - 1
  Ja = matconcat(vector(#ua, s, jets(Wp, ua[s], #select(x -> x == ua[s], A)))~);
  Jb = matconcat(vector(#ub, s, jets(Wp, ub[s], #select(x -> x == ub[s], B)))~);
  print("  jet matrix along Z_a: ", matsize(Ja), " rank ", matrank(Ja), ";  along Z_b: ", matsize(Jb), " rank ", matrank(Jb));
  \\ order-0 entries of the spanning jet vector: P/v along Z_a, P*v along Z_b
  print("  order-0 values of P/v at the points of Z_a: ", vector(#ua, s, subst(P / v, 'T, ua[s])));
  print("  order-0 values of P*v at the points of Z_b: ", vector(#ub, s, subst(P * v, 'T, ub[s])));
};

print("=== {3, 3, -2} ===");      check2([3, 3, -2]);
print("=== {2+i, 2+i, 3} ===");   check2([2 + I, 2 + I, 3]);
print("=== {2, 2, 2} ===");       check2([2, 2, 2]);
quit;
