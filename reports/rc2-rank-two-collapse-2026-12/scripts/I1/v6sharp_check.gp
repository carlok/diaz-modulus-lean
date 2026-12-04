\\ I1: independent exact check of V6's sharpness example (dim W = 6 admits a (4,5) pair-free R, C).
R=[[T^2-2*T-1, -T^2+3*T+3],[-3*T^2-2*T-2, -2*T^2+2*T+1],[T^2-3, T^2+T+1],[3*T-1, 2*T^2-2*T-2]];
C=[[-2*T^3-T^2+3, T^3-2*T^2+1],[-T^3+T^2+2*T+3, 3*T^3+T^2-T+1],[-2*T^3-3*T^2-2, 2*T^3+T^2+T-2],[-3*T^3+T^2-2*T-3, -T^2+T+3],[-2*T^3-2*T^2+2*T+3, -2*T^3+T^2+2*T+2]];
cm(L,n)=matrix(n+1,#L,i,j,polcoeff(L[j],i-1,T));
vm(V,n)=matrix(2*(n+1),#V,i,j,if(i<=n+1,polcoeff(V[j][1],i-1,T),polcoeff(V[j][2],i-n-2,T)));
print("dim R = ", matrank(vm(R,2)), ", dim C = ", matrank(vm(C,3)));
P=[]; for(i=1,#R,for(j=1,#C,P=concat(P,[R[i][1]*C[j][1]+R[i][2]*C[j][2]])));
print("dim span(R.C) = ", matrank(cm(P,5)), "  (max degree ", vecmax(apply(poldegree,P)), ")");
\\ kernel of Lambda^2 V -> K
pairs(n)=my(v=[]);for(i=1,n,for(j=i+1,n,v=concat(v,[[i,j]])));v;
l2ker(V,deg)=my(pr=pairs(#V),D=vector(#pr,k,my(a=pr[k][1],b=pr[k][2]);V[a][1]*V[b][2]-V[a][2]*V[b][1]));[pr,matker(cm(D,deg))];
\\ R: 4-dim, one Pluecker quadric p12p34-p13p24+p14p23
[prR,KR]=l2ker(R,4); print("dim ker(L2 R -> K) = ", #KR);
idx(pr,i,j)=for(k=1,#pr,if(pr[k]==[i,j],return(k)));0;
if(#KR==1, v=KR[,1]; q=v[idx(prR,1,2)]*v[idx(prR,3,4)]-v[idx(prR,1,3)]*v[idx(prR,2,4)]+v[idx(prR,1,4)]*v[idx(prR,2,3)]; print("R: Pluecker form at the kernel vector = ", q, "  (nonzero => R pair-free)"));
\\ C: 5-dim, 5 Pluecker quadrics; kernel L of dim m; no common zero on P(L) iff the quadrics generate all forms of degree m+1
[prC,KC]=l2ker(C,6); m=#KC; print("dim ker(L2 C -> K) = ", m);
X=vector(m,i,eval(Str("x",i))); p=KC*X~;
pl(i,j)=if(i<j,p[idx(prC,i,j)],-p[idx(prC,j,i)]);
Q=[]; S=[1,2,3,4,5]; forsubset([5,4],s, my(a=s[1],b=s[2],c=s[3],d=s[4]); Q=concat(Q,[pl(a,b)*pl(c,d)-pl(a,c)*pl(b,d)+pl(a,d)*pl(b,c)]));
\\ monomials of degree k in X
mons(k)=my(L=[]);forvec(e=vector(m,i,[0,k]),if(vecsum(e)==k,L=concat(L,[prod(i=1,m,X[i]^e[i])])));L;
M2=mons(m+1-2); Md=mons(m+1);
G=[]; for(i=1,#Q,for(j=1,#M2,G=concat(G,[Q[i]*M2[j]])));
coefmat=matrix(#Md,#G,a,b,my(g=G[b],mo=Md[a],c=g);for(t=1,m,c=polcoeff(c,poldegree(mo,X[t]),X[t]));c);
print("degree-", m+1, " part of the Pluecker ideal on P(L): rank ", matrank(coefmat), " of ", #Md, "  (full => C pair-free)");
quit;
