\\ F2: exact test of S6's key claim (some r in R with rank A(r) <= 3) on samples with dim span{r.c} <= 5.
setrand(20261204);
cv(p,n)=vector(n+1,i,polcoeff(p,i-1,'T));
\\ span dimension of a list of polynomials (degree <= n)
spdim(L,n)=matrank(matconcat(vector(#L,i,cv(L[i],n)~)));
\\ A(r): matrix of c_j -> r.c_j in coordinates of a basis Wb of W (degree <= n)
Amat(r,Cb,Wb,n)={my(B=matconcat(vector(#Wb,i,cv(Wb[i],n)~)),M);
  M=matconcat(vector(#Cb,j,matsolve(B, cv(r[1]*Cb[j][1]+r[2]*Cb[j][2],n)~)));M};
rc()=random(21)-10;
\\ Sample 2: R6 = T*Q[T]_{<=2} + (T-1)*Q[T]_{<=2}, C6 = (T-1)*Q[T]_{<=2} + T*Q[T]_{<=2}; W = T(T-1)Q[T]_{<=4}
R6=concat(vector(3,i,[T*T^(i-1),0]),vector(3,i,[0,(T-1)*T^(i-1)]));
C6=concat(vector(3,i,[(T-1)*T^(i-1),0]),vector(3,i,[0,T*T^(i-1)]));
{for(trial=1,3,
  GR=matrix(5,6,i,j,rc()); GC=matrix(5,6,i,j,rc());
  R=vector(5,i,sum(j=1,6,GR[i,j]*R6[j])); C=vector(5,i,sum(j=1,6,GC[i,j]*C6[j]));
  P=concat(vector(5,i,vector(5,j,R[i][1]*C[j][1]+R[i][2]*C[j][2])));
  print("trial ",trial,": dim R=",matrank(matconcat(vector(5,i,concat(cv(R[i][1],3),cv(R[i][2],3))~))),
        " dim C=",matrank(matconcat(vector(5,i,concat(cv(C[i][1],3),cv(C[i][2],3))~))),
        " dim span{r.c}=",spdim(P,6));
  Wb=vector(5,i,T*(T-1)*T^(i-1));
  \\ r in R with first coordinate 0: solve sum x_i R[i][1] = 0
  K=matker(matconcat(vector(5,i,cv(R[i][1],3)~)));
  r=[sum(i=1,5,K[i,1]*R[i][1]),sum(i=1,5,K[i,1]*R[i][2])];
  print("  r = ",r,"  rank A(r) = ",matrank(Amat(r,C,Wb,6)),"  (S6 predicts some r with rank <= 3)");
  \\ also: rank of A at the generic point of R (symbolic x)
  rg=[sum(i=1,5,eval(Str("x",i))*R[i][1]),sum(i=1,5,eval(Str("x",i))*R[i][2])];
  print("  generic rank A = ",matrank(Amat(rg,C,Wb,6)));
);}
\\ Sample 1 (Weil restriction of Q[s]_{<=4}, T=s^2): R rows (a,T b), C cols (c,d); W = Q[T]_{<=4}
R1=[[1,0],[0,T],[T,0],[0,T^2],[T^2,0]]; C1=[[1,0],[0,1],[T,0],[0,T],[T^2,0]];
P1=concat(vector(5,i,vector(5,j,R1[i][1]*C1[j][1]+R1[i][2]*C1[j][2])));
print("Weil sample: dim span{r.c}=",spdim(P1,4));
W1=vector(5,i,T^(i-1));
print("  rank A((1,0)) = ",matrank(Amat([1,0],C1,W1,4)),"; generic rank = ",matrank(Amat([x1+x3*T+x5*T^2,x2*T+x4*T^2],C1,W1,4)));
quit
