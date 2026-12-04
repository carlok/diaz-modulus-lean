\\ V6 library: exact (over Q) closure search for (R, C) with R.C inside W, and an exact pair test.
\\ Vectors are 2-vectors of polynomials in T. W is a vector of polynomials of degree <= D.
dot(r,c)= r[1]*c[1]+r[2]*c[2];
annW(W,D)= my(M=matrix(D+1,#W,i,j,polcoeff(W[j],i-1,'T))); matker(M~)~;
boxb(a1,a2)= my(L=List()); for(i=0,a1,listput(L,[T^i,0])); for(j=0,a2,listput(L,[0,T^j])); Vec(L);
\\ all x in span(B) with x.v in W for every v in V0 (Q annihilates W inside P_D)
slv(B,V0,Q,D)={
  my(nB=#B, rows=List(), K);
  if(#V0==0 || matsize(Q)[1]==0, return(B));
  for(t=1,#V0, my(Mt=Q*matrix(D+1,nB,i,k,polcoeff(dot(B[k],V0[t]),i-1,'T)));
    for(i=1,matsize(Mt)[1], listput(rows, Mt[i,])));
  if(#rows==0, return(B));
  K=matker(matconcat(Vec(rows)~));
  vector(#K,j, sum(k=1,nB,K[k,j]*B[k]));
}
closure(BR,BC,C0,Q,D)={
  my(R,C=C0,dr=-1,dc=-1,it=0);
  while(it<8, it++;
    R=slv(BR,C,Q,D); C=slv(BC,R,Q,D);
    if(#R==dr && #C==dc, break); dr=#R; dc=#C);
  [R,C];
}
sub(V,k)= if(k>=#V, return(V)); my(A); until(matrank(A)==k, A=matrix(k,#V,i,j,random(41)-20)); vector(k,i,sum(j=1,#V,A[i,j]*V[j]));
\\ ---------- exact pair test ----------
\\ returns 1 if no two Q-bar-independent elements of span(V) are K-proportional (certified), 0 otherwise.
\\ Method: L = kernel of Lambda^2 span(V) -> K, (u^v) -> det(u,v); a pair exists iff P(L) meets G(2,d).
\\ For d<=3 every 2-vector is decomposable. Otherwise: if dim P(L) >= codim G, a pair exists; else
\\ Macaulay test: the Pluecker quadrics restricted to L (m variables) have no common zero over Q-bar iff the
\\ ideal contains all forms of degree m+1 (a regular sequence of m quadrics exists iff the zero set is empty).
madd(~M,k,v)= if(mapisdefined(M,k), mapput(M,k,mapget(M,k)+v), mapput(M,k,v));
pairfree(V)={
  my(d=#V, idx=List(), Dl=List(), md=0, M, L, m, ix, cod, quads, B, monsdeg, rowsL, cols, ncol, nrow);
  if(d<2, return(1));
  for(i=1,d,for(j=i+1,d, listput(idx,[i,j]); my(p=V[i][1]*V[j][2]-V[i][2]*V[j][1]); listput(Dl,p);
     if(p!=0, md=max(md,poldegree(p,'T)))));
  M=matrix(md+1,#Dl,i,k,polcoeff(Dl[k],i-1,'T));
  L=matker(M); m=#L; if(m==0, return(1));
  if(d<=3, return(0));
  cod=d*(d-1)/2-1-2*(d-2);
  if(m-1>=cod, return(0));
  ix=Map(); for(k=1,#idx, mapput(ix,idx[k],k));
  \\ quadrics: for i<j<k<l: p_ij p_kl - p_ik p_jl + p_il p_jk, as symmetric matrices in lambda
  quads=List();
  forsubset([d,4],s, my(i=s[1],j=s[2],k=s[3],l=s[4]);
    my(a=mapget(ix,[i,j]),b=mapget(ix,[k,l]),c=mapget(ix,[i,k]),e=mapget(ix,[j,l]),f=mapget(ix,[i,l]),g=mapget(ix,[j,k]));
    B=matrix(m,m,x,y, (L[a,x]*L[b,y]+L[a,y]*L[b,x]) - (L[c,x]*L[e,y]+L[c,y]*L[e,x]) + (L[f,x]*L[g,y]+L[f,y]*L[g,x]));
    if(B!=0, listput(quads,B)));
  if(#quads==0, return(0));
  \\ Macaulay matrix at degree m+1
  my(mon=Map(), nmon=0, rowlist=List());
  forvec(e=vector(m,i,[0,m-1]), if(vecsum(e)==m-1,
    for(q=1,#quads, my(Bq=quads[q], row=Map());
      for(x=1,m,for(y=x,m, my(cf=if(x==y,Bq[x,x]/2,Bq[x,y])); if(cf!=0,
        my(ee=e); ee[x]++; ee[y]++; madd(~row,ee,cf))));
      listput(rowlist,row))));
  \\ index monomials
  my(keys=List());
  for(r=1,#rowlist, my(mm=Mat(rowlist[r])); for(t=1,matsize(mm)[1], if(!mapisdefined(mon,mm[t,1]), nmon++; mapput(mon,mm[t,1],nmon))));
  my(total=binomial(2*m,m));  \\ number of monomials of degree m+1 in m variables = binomial(m+1+m-1, m-1)
  total=binomial(2*m,m-1);
  if(nmon<total, return(0));
  my(MM=matrix(#rowlist,nmon));
  for(r=1,#rowlist, my(mm=Mat(rowlist[r])); for(t=1,matsize(mm)[1], MM[r,mapget(mon,mm[t,1])]=mm[t,2]));
  my(pr=2305843009213693951); if(matrank(MM*Mod(1,pr))==total, return(1)); my(rk=iferr(matrank(MM),E,-1)); if(rk<0, -1, if(rk==total,1,0));
}
spandim(V,D)= matrank(matrix(D+1,#V,i,j,polcoeff(V[j],i-1,'T)));
prods(R,C)= my(L=List()); for(i=1,#R,for(j=1,#C,listput(L,dot(R[i],C[j])))); Vec(L);
maxdeg(V)= my(m=0); for(i=1,#V, if(V[i]!=0, m=max(m,poldegree(V[i],'T)))); m;
