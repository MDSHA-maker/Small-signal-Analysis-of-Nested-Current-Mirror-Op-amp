f=logspace(0,10,1000);
w=2*pi*f;
gm1=15.4e-6;
Cgd1=1.036e-15;
Cjd1=1.493e-15;
r01=4.787e6;
gm2=8.705e-6;
r02=5.202e6;
Cgs2=593.4e-18;
gm3=76.06e-6;
Cjd3=7.599e-15;
Cgd3=4.99e-15;
r03=904e3;
gm4=26.44e-6;
Cgs4=2.068e-15;
r04=1.816e6;
Cgs6=738.6e-18;
r06=3.803e6;
gm6=13.22e-6;
gm7=13.72e-6;
Cgs7=738.6e-18;
r07=3.8e6;
Cl=50e-15;
r08=2.493e6;
r09=12.82e6;
Cgd9=0;
Cgd8=0;
H1=(gm1-1i*Cgd1.*w)./(1i*Cgd1.*w+gm2+1/r01+1/r02+1i*(Cgs2+Cgs4+Cjd1).*w);%adjustment factor
%semilogx(f,abs(H1));
H2=-(gm3+H1*gm4-1i*Cgd3.*w)./(gm6+1i*Cgd3.*w+1i*(Cgs6+Cgs7+Cjd3).*w+1/r03+1/r06+1/r04);
H3=-(1./(1/r09+1/r08+1/r07+1i*(Cl+Cgd9+Cgd8).*w))*gm7.*H2;
Fdb=20*log10(abs(H3));
Phase=rad2deg(unwrap(angle(H3)));
semilogx(f,Fdb);
disp('DC Gain from Matlab:');
Fdb(1)
disp('3dB Bandwidth');
for i=1:length(Fdb)
    if Fdb(i)<=(Fdb(1)-3)
        f(i)
        break;
    end
end
disp('Unity gain Bandwidth');
for i=1:length(Fdb)
    if Fdb(i)<=0
        f(i)
        break;
    end
end
disp('Phase margin');
for i=1:length(Fdb)
    if Fdb(i)<=0
        180+Phase(i)
        break;
    end
end
%semilogx(f,rad2deg(angle(H1)));

