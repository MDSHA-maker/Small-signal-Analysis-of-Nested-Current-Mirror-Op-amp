f=logspace(0,10,1000);
w=2*pi*f;
gm1=16.36e-6;%15.4e-6;
Cgd1=3.95e-15;%1.036e-15;
Cjd1=5.881e-15;%1.493e-15;
r01=7.181e6;%4.787e6;
gm2=10.67e-6;%8.705e-6;
r02=8.128e6;%5.202e6;
Cgs2=19.48e-15;%593.4e-18;
gm3=32.72e-6;%76.06e-6;
Cjd3=11.76e-15;%7.599e-15;
Cgd3=7.9e-15;%4.99e-15;
r03=3.59e6;%904e3;
gm4=16e-6;%26.44e-6;
Cgs4=29.23e-15;%2.068e-15;
r04=5.421e6;%1.816e6;
Cgs6=9.751e-15;%738.6e-18;
r06=16.18e6;%3.803e6;
gm6=5.354e-6;%13.22e-6;
gm8=49.08e-6;%32.72e-6;%76.06e-6;
Cjd8=17.64e-15;%11.76e-15;%7.599e-15;
Cgd8=11.85e-15;%7.9e-15;%4.99e-15;
r08=2.395e6;%3.59e6;%904e3;
gm9=26.77e-6;%16e-6;%26.44e-6;
Cgs9=48.75e-15;%29.23e-15;%2.068e-15;
r09=3.232e6;%5.421e6;%1.816e6;
Cgs10=9.727e-15;%9.751e-15;%738.6e-18;
r10=16.38e6;%16.18e6;%3.803e6;
gm10=5.297e-6;%5.354e-6;%13.22e-6;
gm_last=22.7e-6;%13.72e-6;
Cgs_last=38.87e-15;%738.6e-18;
r_nlast=7.941e6;%3.8e6;
Cl=50e-15;
r_plast=3.778e6;%2.493e6;
r_cmfb=8.944e6;%12.82e6;
Cgd_plast=149e-18;
Cgd_cmfb=120.5e-18;
step=3;
H=zeros(step+1,length(w));
x=1:length(H);
gm_in=[0 gm1 gm3 gm8];
gm_fbcurrmirr=[0 0 gm4 gm9];
Cgd_in=[0 Cgd1 Cgd3 Cgd8];
r_in=[Inf r01 r03 r08];
r_mirror=[Inf r02 r06 r10];
r_fbcurrmirr=[Inf Inf r04 r09];
Cgs_mirror=[0 Cgs2 Cgs6 Cgs10];
Cgs_fbcurrmirr=[0 Cgs4 Cgs9 Cgs_last];
Cjd_in=[0 Cjd1 Cjd3 Cjd8];
gm_mirror=[0 gm2 gm6 gm10];
Z_L=1/r_nlast+1/r_plast+1/r_cmfb;
%(gm3+H1*gm4-1i*Cgd3.*w)./(gm6+1i*Cgd3.*w+1i*(Cgs6+Cgs7+Cjd3).*w+1/r03+1/r06+1/r04);
for x=2:step+1
    %gm_in(x)
    %gm_fbcurrmirr(x)
    H(x,:)=(gm_in(x)+H(x-1,:).*gm_fbcurrmirr(x)-1i*Cgd_in(x).*w)./(gm_mirror(x)+1/r_in(x)+1/r_mirror(x)+1/r_fbcurrmirr(x)+1i*(Cgs_mirror(x)+Cgs_fbcurrmirr(x)+Cjd_in(x)).*w+1i*Cgd_in(x).*w);
end
H3=(1./(Z_L+1i*(Cl+Cgd_plast+Cgd_cmfb).*w))*gm_last.*H(end,:);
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
%semilogx(f,rad2deg(unwrap(angle(H3))));
semilogx(f,H(2,:));


    
    
