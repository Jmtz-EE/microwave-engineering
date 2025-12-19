%NUTL Microstrip Design
clc;close all; clear all;
L = 74.48e-3; %length of transmission line 
Z0 = 50;
c  = 3e8;
%Material RT/Duroid 5880
er = 2.20;
h = 0.787e-3;
tand = 0.0009; %@10GHz 
ulower1 = 0.01;
points = 2000;
umax1 = 0.999;
ulower2 = 1;
umax2 = 5.0;
u1 = linspace(ulower1,umax1,points);
u2 = linspace(ulower2,umax2,points);
 
%LPF pass band 10MHz - 3.2GHz 
f = (10:20:8000)*1e6;
fmax = f(end);
lambdaMin = c/(fmax* sqrt(er));
 
%microstrip Line design formulas
%w/h < 1
ereff1 = (er+1)/2 + (er-1)/2 .* (1./sqrt(1+12.*u1) + 0.04.*(1-u1).^2); 
Z01 = 60./sqrt(ereff1) .* log(8.* u1.^-1  + (1/4).*u1); 
%w/h >= 1
ereff2 = (er+1)/2 + (er-1)./(2.*sqrt(1 + 12.*u2.^-1));
Z02 = (120*pi) ./ (sqrt(ereff2).* (u2 + 1.393 + (2/3).*log(u2 + 1.444)));
%finding best match 
[error1, index1] = min(abs(Z0-Z01));
[error2, index2] = min(abs(Z0-Z02));
%find the best width to match Z0 = 50
if error1 <= error2 
    uBest = u1(index1);
    Z0Best = Z01(index1);
    erEffBest = ereff1(index1);
else
    uBest = u2(index2);
    Z0Best = Z02(index2);
    erEffBest = ereff2(index2);
end
 
%Microstrip Line Quasi-Static Solutions
%Fourier Series Expansion
N = ceil(30*L/lambdaMin); %1/10th lambda @ fmax
dz = L/N;
z  = ((0.5:1:N-0.5)*dz);
%Fourier Parameters
CFP = [0.8681 0.0078 -0.1149 -0.029 -0.1061 0.5081];
S = [0 0.5081 -0.0013 0.0281 -1.0138 1.0667]; 
 
lnU = zeros(1,N);
 
for n = 0:5
    lnU = lnU + CFP(n+1)*cos(2*pi*n*z/L) + S(n+1)*sin(2*pi*n*z/L);
end
w = h*exp(lnU);
W =2*w;
u = W/h;
%solver for each sections impedance, and ereff
eeff = zeros(1,N);
Zc   = zeros(1,N);
idxN = (u < 1);
idxW = ~idxN;
 
eeff(idxN) = (er+1)/2 + (er-1)/2 .* (1./sqrt(1 + 12./u(idxN)) + 0.04.*(1 - u(idxN)).^2);
Zc(idxN)   = 60./sqrt(eeff(idxN)) .* log(8./u(idxN) + 0.25.*u(idxN));
 
eeff(idxW) = (er+1)/2 + (er-1)./(2.*sqrt(1 + 12./u(idxW)));
Zc(idxW)   = (120*pi) ./ ( sqrt(eeff(idxW)) .* (u(idxW) + 1.393 + (2/3).*log(u(idxW) + 1.444)) );
 
 
S11 = zeros(size(f));
 
for k = 1:length(f)
    T = eye(2);
    beta  = (2*pi*f(k)/c).*sqrt(eeff);  % vector over z
 
    for i = 1:N
        th = beta(i)*dz;
        Ti = [cos(th), 1j*Zc(i)*sin(th);
              1j*(1/Zc(i))*sin(th), cos(th)];
        T = T*Ti;
    end
 
    A=T(1,1); B=T(1,2); Cc=T(2,1); D=T(2,2);
    S11(k) = (A + B/Z0 - Cc*Z0 - D) / (A + B/Z0 + Cc*Z0 + D);
end
 
 
magS11 = max(abs(S11), 1e-12);      % avoid log10(0)
S11dB  = 20*log10(magS11);          % this is the usual “S11 (dB)” plot
RL     = -S11dB;                    % return loss (positive)

figure;
plot(f/1e9, S11dB, 'LineWidth', 1.5); grid on;
xlabel('Frequency (GHz)'); ylabel('S_{11} (dB)');
title('S_{11} in dB');
yline(-10,'--'); % optional: -10 dB matching line

figure;
plot(f/1e9, RL, 'LineWidth', 1.5); grid on;
xlabel('Frequency (GHz)'); ylabel('Return Loss (dB)');
title('Return Loss');
