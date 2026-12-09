\\ Brute-force configurations of degree <= 2 over F_49 for the F_7 space with none over F_7 (deg <= 3).
read("none_case.gp");
a = ffgen(p^2,'a); one = a^0;
F = Frows*one;
Fperp = matker(F);                         \\ columns: functionals c on P_m with F*c = 0
Fp = Fperp~;                                \\ rows
zdim(x,r) = {my(nz=m-r+1, M=matrix(2*#Fp[,1],nz)); my(rows=#Fp[,1]);
  for(s=1,2, for(i=1,rows, for(j=1,nz, M[(s-1)*rows+i,j] = sum(k=0,r, x[s][k+1]*Fp[i,k+j])))); nz - matrank(M)};
elts = concat([0*one], vector(p^2-1,k,a^(k-1)));
found=0; cnt=0;
for(r=1,2,
  for(pa=0,r, for(pb=pa+1,r,
    f1=[j|j<-[pa+1..r],j!=pb]; f2=[pb+1..r];
    forvec(v1=vector(#f1,i,[1,p^2]),
      forvec(v2=vector(#f2,i,[1,p^2]),
        x1=vector(r+1,i,0*one); x1[pa+1]=one; for(i=1,#f1,x1[f1[i]+1]=elts[v1[i]]);
        x2=vector(r+1,i,0*one); x2[pb+1]=one; for(i=1,#f2,x2[f2[i]+1]=elts[v2[i]]);
        cnt++;
        d=zdim([x1,x2],r);
        if(d>=3, found++; if(found<=5, print("config r=",r," X=",x1," , ",x2," dimZ=",d)))))))));
print("pencils tested: ",cnt,"  configurations found over F_49 (deg<=2): ",found);
