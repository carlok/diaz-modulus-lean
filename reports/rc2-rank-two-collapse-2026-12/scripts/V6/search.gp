default(parisizemax,"4G");
\\ V6 main search: for many 5-dim W (monomial, polynomial, hulls), every splitting box (alpha,beta),
\\ closures of seeds; on every closed pair (Rb, Cb) test, on generic subspaces:
\\  T1 (S45; S2/S3/S4): R 4-dim, C 5-dim  => R or C has a pair (two Q-bar-indep. K-proportional elements)
\\  T2 (S55; S6):       R 5-dim, C 5-dim  => C has a pair (and R has a pair)
\\  T3 (S2 Th.1, (3,7)): R 3-dim pair-free, C 6-dim => C has a pair
read("lib.gp");
setrand(20261204);
cnt=Map(); inc(k)=madd(~cnt,k,1);
viol=List();
pf(V)= my(x=pairfree(V)); if(x<0, inc(Str("undecided pair tests, d=",#V))); x==1;
testpair(W,D,R,C,tag)={
  my(dr=#R, dc=#C);
  if(spandim(prods(R,C),D)>5, error("product escapes W"));
  for(sw=0,1, my(A=if(sw,C,R), B=if(sw,R,C), da=#A, db=#B);
    if(da>=4 && db>=5, inc("T1 cases"); my(a=pf(sub(A,4)), b=pf(sub(B,5)));
      if(a, inc("T1 R pair-free (C must have pair)")); if(b, inc("T1 C pair-free (R must have pair)"));
      if(a&&b, listput(viol,["T1",tag,W,A,B]); print("VIOLATION T1 ",tag)));
    if(da>=5 && db>=5, inc("T2 cases"); my(b=pf(sub(B,5)));
      if(b, listput(viol,["T2",tag,W,A,B]); print("VIOLATION T2 ",tag)));
    if(da>=4 && db>=6, inc("T4 cases"); if(pf(sub(B,6)), listput(viol,["T4",tag,W,A,B]); print("VIOLATION T4 ",tag)));
    if(da>=3 && db>=6, inc("T3 cases"); my(a=pf(sub(A,3)));
      if(a, inc("T3 R pair-free"); my(b=pf(sub(B,6))); if(b, listput(viol,["T3",tag,W,A,B]); print("VIOLATION T3 ",tag)))));
}
runW(W,D,tag,nseed)={
  my(Q=annW(W,D));
  if(matrank(matrix(D+1,#W,i,j,polcoeff(W[j],i-1,'T)))!=5, return);
  inc("W tested");
  for(al=0,D, for(be=0,al,
    my(BC=boxb(al,be), BR=boxb(D-al,D-be), seen=Map());
    my(seeds=List());
    for(s=1,nseed, listput(seeds,[sub(BC,1),0]); listput(seeds,[sub(BR,1),1]));
    \\ structured seeds: monomial-type vectors (T^i, lam T^j)
    for(s=1,nseed, my(i=random(al+1), j=random(be+1), lam=random(3)-1);
      listput(seeds,[[[T^i,lam*T^j]],0]);
      my(i2=random(D-al+1), j2=random(D-be+1)); listput(seeds,[[[T^i2,lam*T^j2]],1]));
    for(s=1,#seeds, my(sd=seeds[s], RC);
      if(sd[2]==0, RC=closure(BR,BC,sd[1],Q,D), my(CR=closure(BC,BR,sd[1],Q,D)); RC=[CR[2],CR[1]]);
      my(R=RC[1],C=RC[2]); inc("closures");
      if(#R>=3 && #C>=3 && max(#R,#C)>=5, my(key=[#R,#C]);
        inc(Str("closed pair dims ",key));
        testpair(W,D,R,C,Str(tag," ab=",[al,be]," dims=",key))))));
}
\\ ---- family 1: monomial W, exponents S in [0,D], 0 and D in S ----
{for(D=4,8, forsubset([D-1,3],s, my(S=concat([0],concat(Vec(s),[D])));
  runW(vector(5,i,T^S[i]),D,Str("mono ",S),2)));}
print("after monomial: ",Mat(cnt));
\\ ---- family 2: hulls, family A: T^4*span(1,T,1/T,T^4+aT^2,T^-4+bT^-2) ----
{foreach([[1,1],[2,1/2],[1,100],[20,20],[3,-5],[-1,-1],[7,1]],ab,
  runW([T^4,T^5,T^3,T^8+ab[1]*T^6,1+ab[2]*T^2],8,Str("famA ",ab),2));}
\\ ---- family 3: hulls span(1,T,rho/T,z,z^sigma), z polynomial with rational coefficients ----
{foreach([[T^3+2*T,1],[T^3+T^2,1],[T^4+T,2],[T^2+3*T,1],[T^3-T+5,3],[T^4+T^3,1]],zz,
  my(z=zz[1],rho=zz[2],k=poldegree(z,'T), zs=subst(z,'T,rho/T));
  runW([T^k,T^(k+1),rho*T^(k-1),T^k*z,T^k*zs],2*k,Str("hull z=",z," rho=",rho),2));}
\\ ---- family 4: random 5-dim W inside P_D ----
for(D=5,7, for(t=1,3, runW(vector(5,i,sum(j=0,D,(random(21)-10)*T^j)),D,Str("rand D=",D),1)));
\\ ---- family 5: W = U*V with U 2-dim, V 3-dim, forced to dim 5 (configurations present) ----
runW([1,T,T^2,T^3,T^4],4,"P4",3);
runW([1,T^2,T^3,T^4,T^5],5,"U=<1,T^2>,V=<1,T,T^3>?",2);
print("FINAL: ",Mat(cnt));
print("violations: ",#viol);
for(i=1,#viol, print(viol[i]));
quit;
