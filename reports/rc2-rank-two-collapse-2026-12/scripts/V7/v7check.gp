\\ V7 exact illustrations (gp, exact over Q). Not part of the proof.
\\ (1) Why (B0) is needed: W = <1,T^2,T^4,T^6,T^8> does not generate Q(T); phi_W is 2:1, so
\\     W(-t) = W(-(-t)) and dim W(-t-(-t)) = 4 = N-1 for every t (two-point count fails without (B0)).
\\ (2) (B2) Klein bound: span{det(r,r')} for a random 4-dim R in Q[T]^2_{<=2} with no K-proportional pair has
\\     dim 5 (so e >= 4); with a planted proportional pair the kernel of Lambda^2 R -> K contains decomposables.
W = [1, T^2, T^4, T^6, T^8];
dimvan(W, pts) = {
  my(M = matrix(#pts, #W, i, j, subst(W[j], T, pts[i])));
  #W - matrank(M);
}
print("(1) dim W(-t-(-t)) for t = 1,2,3: ", vector(3, k, dimvan(W, [k, -k])), "  (N - 1 = 4)");
dimdet(R) = {
  my(L = List());
  for (i = 1, #R, for (j = i + 1, #R, listput(L, R[i][1]*R[j][2] - R[i][2]*R[j][1])));
  my(D = 0); for (k = 1, #L, D = max(D, poldegree(L[k], T)));
  my(M = matrix(#L, D + 1, k, m, polcoef(L[k], m - 1, T)));
  matrank(M);
}
setrand(7);
rp() = sum(k = 0, 2, (random(21) - 10) * T^k);
R1 = vector(4, i, [rp(), rp()]);
print("(2) random R: dim span det = ", dimdet(R1), " (>= 5 needed; target Q[T]_{<=4} has dim 5)");
R2 = [[1, 0], [T, 0], [0, 1], [0, T]];
print("    planted R = <(1,0),(T,0),(0,1),(0,T)>: dim span det = ", dimdet(R2), " (kernel 3, contains decomposables)");
