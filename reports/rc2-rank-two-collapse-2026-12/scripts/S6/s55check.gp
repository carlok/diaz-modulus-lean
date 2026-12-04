\\ S6: exact checks for S55 (rank <= 3 locus of 5x5 matrices; Porteous on P^4).
\\ 1. Porteous class of {rank <= 3} for O^5 -> O(1)^5 on P^4: det[[c2,c3],[c1,c2]], c = (1+h)^5.
cc(i) = polcoef((1+h)^5, i, h);
print("Porteous rank<=3, 5x5 on P^4: ", cc(2)^2 - cc(1)*cc(3), " * h^4 (nonzero => locus non-empty)");
\\ 2. degree of the determinantal variety {rank <= r} of n x n: prod_{i=0}^{n-r-1} (n+i)! i! / ((r+i)! (n-r+i)!)
degdet(n,r) = prod(i=0, n-r-1, (n+i)!*i!/((r+i)!*(n-r+i)!));
print("degree of {rank<=3} in P^24: ", degdet(5,3));
\\ 3. codimension: Jacobian of all 4x4 minors at a rank-3 point equals codim 4 (tangent space dim 21 = 3*(5+5-3)).
X = matrix(5,5,i,j, eval(Str("x",i,"_",j)));
vars = concat(vector(5,i, vector(5,j, X[i,j])));
vars = concat(Vec(vars));
minors4 = List();
{forsubset([5,4], I, forsubset([5,4], J,
  listput(minors4, matdet(matrix(4,4,a,b, X[I[a],J[b]]))) ));}
pt = matrix(5,5,i,j, (i==j && i<=3) + (i==1&&j==4)*2 + (i==5&&j==2)*0);
\\ substitute a rank-3 point
subsall(f) = {my(g=f); for(i=1,5, for(j=1,5, g = subst(g, X[i,j], pt[i,j]))); g};
J = matrix(#minors4, 25, k, m, subsall(deriv(minors4[k], vars[m])));
print("rank of pt = ", matrank(pt), "; Jacobian rank of 4x4 minors at pt = ", matrank(J), " (expect 4)");
\\ 4. general count for N = dim W: d - 1 >= 2(N - l + 2) forces a K-line meeting C in dim >= 2
{for(d=3,7, for(l=d,9, my(N=5, cod = if(l > N+2, 0, 2*(N-l+2)));
   if((d-2)*(l-2) > 4, print("shape (",d,",",l,"): codim of rank<=l-2 in Hom(C,W) = ", cod,
     ", dim P(R) = ", d-1, if(d-1 >= cod, "  => some K-line meets C in dim >= 2", "  => no conclusion")))));}
\\ transposed direction for (4,5): rank <= d-2 maps R -> W, dim P(C) = l-1
print("(4,5) other side: codim rank<=2 in Hom(R^4,W^5) = ", 2*(5-4+2), " > dim P(C) = 4: no conclusion");
