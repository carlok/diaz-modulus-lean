default(threadsizemax, 2000000000); default(nbthreads, 1);
default(parisizemax, 2000000000);
\\ F4: exact sample tests of S6 (S55 by a dimension count).
\\ Part 1: random integer 5-dim space of 5x5 matrices L(x) = sum x_i A_i; Hilbert function over Q of the ideal of
\\ 4x4 minors (exact matrank of the Macaulay matrix). Theory: zero-dim scheme of degree 50 in P^4 (non-empty).
\\ Part 2: an actual datum R, C in Q[T]^2 (5-dim each) with R.C in W = Q[T]_{<=4}: exhibit an exact rational r in R
\\ with rank A(r) <= 3, and check dim(C cap (Kr)^perp) >= 2 directly.
setrand(20261204);
V = [x1,x2,x3,x4,x5];
B = 9; \\ Kronecker base (> max degree used)
kron(P) = subst(subst(subst(subst(subst(P,x1,y),x2,y^B),x3,y^(B^2)),x4,y^(B^3)),x5,y^(B^4));
mons(t) = { my(L=List()); forvec(e=vector(5,i,[0,t]), if(vecsum(e)==t, listput(L, e))); Vec(L) };
key(e) = sum(i=1,5,e[i]*B^(i-1));
hilb(G, t) = { \\ G: list of homogeneous polys of degree 4
  my(M = mons(t), M4 = mons(t-4), K = vector(#M,j,key(M[j])), rows = List());
  for(g=1,#G, for(m=1,#M4,
     my(P = kron(G[g]*prod(i=1,5,V[i]^M4[m][i])));
     listput(rows, vector(#M, j, polcoef(P, K[j], y)))));
  my(RW = Vec(rows)); binomial(t+4,4) - matrank(matrix(#RW, #M, i, j, RW[i][j]))
};
minors4(L) = { my(G=List()); forsubset([5,4], I, forsubset([5,4], J,
     listput(G, matdet(matrix(4,4,a,b, L[I[a],J[b]]))))); Vec(G) };

\\ ---- Part 1
A = vector(5, i, matrix(5,5,a,b, random(7)-3));
L = sum(i=1,5, V[i]*A[i]);
G = minors4(L);
print("Part 1: random integer L, Hilbert function of I_4 (4x4 minors) over Q:");
for(t=4,7, print("  H(", t, ") = ", hilb(G, t)));

\\ ---- Part 2
rv() = [sum(k=0,2,(random(9)-4)*T^k), sum(k=0,2,(random(9)-4)*T^k)];
\\ basis of Q[T]_{<=2}^2 coordinates: (f,g) -> [coeffs f, coeffs g]
co(v) = concat(vector(3,k,polcoef(v[1],k-1,T)), vector(3,k,polcoef(v[2],k-1,T)));
Rb = vector(5,i,rv()); Cb = vector(5,i,rv());
print("Part 2: dim R = ", matrank(Mat(vector(5,i,co(Rb[i]))~)), ", dim C = ", matrank(Mat(vector(5,i,co(Cb[i]))~)));
dotp(r,c) = r[1]*c[1] + r[2]*c[2];
\\ constant direction (a,b) = (2,-3): find r in R cap Q[T]_{<=2}(-b,a) and C cap Q[T]_{<=2}(a,b)
a = 2; b = -3;
\\ r = sum s_i Rb_i lies in K(-b,a) iff a*r1 + b*r2 = 0
MR = matrix(3,5,k,i, polcoef(a*Rb[i][1] + b*Rb[i][2], k-1, T));
KR = matker(MR);
print("  dim R cap K(-b,a) = ", #KR);
s = KR[,1]; r = sum(i=1,5, s[i]*Rb[i]);
Ar = matrix(5,5,k,j, polcoef(dotp(r, Cb[j]), k-1, T));
print("  rank A(r) = ", matrank(Ar), "  (S6 predicts <= 3 somewhere)");
\\ C cap (Kr)^perp computed directly: c with r.c = 0
print("  dim C cap (Kr)^perp = ", 5 - matrank(Ar));
\\ every product lies in W = Q[T]_{<=4}: degrees
print("  max deg of r_i.c_j = ", vecmax(vector(25,m, poldegree(dotp(Rb[(m-1)\5+1], Cb[(m-1)%5+1]), T))));
