clc; clear; close all;

Zref = 50;
Z1   = 75;
ZL   = 30 - 1j*70;

f0 = 5e9;


theta0 = deg2rad(63.80);     
B0     = +0.027862094255;    
w0 = 2*pi*f0;
Csh = B0/w0;                  

c = 299792458;
eeff75 = 1.8060229316;

lambda_g0 = c/(f0*sqrt(eeff75));
Lphys = (theta0/(2*pi))*lambda_g0;   

f = (4.0:0.05:6.0)*1e9;
S11 = zeros(size(f));

for k = 1:length(f)
    w = 2*pi*f(k);
    beta = w*sqrt(eeff75)/c;
    theta = beta*Lphys;

    Zin_line = Z1*(ZL + 1j*Z1*tan(theta)) / (Z1 + 1j*ZL*tan(theta));
    Yin_line = 1/Zin_line;

    Ysh = 1j*w*Csh;

    Ytot = Yin_line + Ysh;
    Zin_tot = 1/Ytot;

    S11(k) = (Zin_tot - Zref)/(Zin_tot + Zref);
end

S11mag = abs(S11);
S11dB  = 20*log10(S11mag);

figure; plot(f/1e9, S11dB); grid on;
xlabel('Frequency (GHz)'); ylabel('|S11| (dB)'); title('Project 1 S11');

mask = (S11mag < 0.316);
disp('Freq points where |S11| < 0.316:');
disp([f(mask).'/1e9, S11mag(mask).']);
