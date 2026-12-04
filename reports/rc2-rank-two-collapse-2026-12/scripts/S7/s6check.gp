\\ S7 independent check of S6 steps 3 (codimension 4 of rank<=3 in 5x5) and the Porteous number.
\\ (1) Jacobian of all 4x4 minors at a rank-3 point = tangent codimension.
X = matrix(5,5,i,j, eval(Str("x",i,"_",j)));
vars = concat(vector(5,i, vector(5,j, eval(Str("x",i,"_",j)))));
vars = concat(vars);
minors4 = List();
forsubset([5,4], I, forsubset([5,4], J, listput(minors4, matdet(matrix(4,4,a,b, X[I[a],J[b]])))));
pt = [1,0,0,0,0; 0,1,0,0,0; 0,0,1,0,0; 0,0,0,0,0; 0,0,0,0,0];
subspt(f) = {my(g=f); for(i=1,5, for(j=1,5, g = subst(g, eval(Str("x",i,"_",j)), pt[i,j]))); g};
J = matrix(#minors4, 25, k, m, subspt(deriv(minors4[k], vars[m])));
print("rank of Jacobian of 4x4 minors at diag(1,1,1,0,0): ", matrank(J), "  (expect 4)");
\\ a generic-ish rank-3 point too
pt = [1,2,0;0,1,1;1,0,3;2,3,1;1,3,4] * [1,0,2,1,3;0,1,1,2,1;1,1,0,1,2];
print("rank of pt2 = ", matrank(pt));
J = matrix(#minors4, 25, k, m, subspt(deriv(minors4[k], vars[m])));
print("rank of Jacobian at second point: ", matrank(J));
\\ (2) Porteous: O^5 -> O(1)^5 on P^4, rank<=3, class det[c2 c3; c1 c2] of c(F-E)=(1+h)^5
c = Vec(Pol((1+h)^5));
c = Vecrev(Pol((1+h)^5));
print("c1,c2,c3 = ", c[2], " ", c[3], " ", c[4], "  Porteous c2^2-c1c3 = ", c[3]^2 - c[2]*c[4]);
\\ (3) dimension count: dim P(R) + dim(rank<=3) - 24 = 4 + 20 - 24
print("4 + (24-4) - 24 = ", 4 + 20 - 24, " >= 0");
quit;
