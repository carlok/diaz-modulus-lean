\\ Analyze the F_7 case with no configuration found over F_7 in degree <= 3.
read("none_case.gp");
F = Frows*Mod(1,p);                 \\ n x (m+1), coefficient of T^j in column j+1
print("factor w over F_7: ", factormod(w,p));
\\ F^2 and Psi
pr=List(); for(i=1,n,for(j=i,n, a=Pol(Vecrev(lift(F[i,])),'T); b=Pol(Vecrev(lift(F[j,])),'T); listput(pr, Vecrev(a*b,2*m+1))));
M2=Mat(Mod(Mat(Vec(pr))~,p)); \\ columns = products? 
M2=matrix(#pr,2*m+1,i,j,pr[i][j])*Mod(1,p);
print("dim F^2 = ", matrank(M2));
Psi = matker(M2);  \\ columns: functionals psi on P_{2m}
print("dim Psi = ", #Psi);
H(psi)=matrix(m+1,m+1,i,j,psi[i+j-1]);
for(k=1,#Psi, print(" rank B_psi basis ",k,": ", matrank(H(Psi[,k]))));
\\ random combos
rk=vector(20,t, matrank(H(Psi*vectorv(#Psi,i,Mod(random(p),p)))));
print(" ranks of 20 random psi: ", rk);
\\ kernel of a max-rank psi
psi=Psi*vectorv(#Psi,i,Mod(random(p),p)); K=matker(H(psi));
g=0; for(k=1,#K, g=gcd(g, Pol(Vecrev(lift(K[,k])),'T)*Mod(1,p))); print(" gcd of kernel = ", g, "  factor: ", factor(g));
