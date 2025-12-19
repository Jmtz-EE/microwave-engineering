clear; clc; close all;
%Constants
c0 = 3 * 10^8;
u0 = 4 * pi * 10^-7;
e0 = 8.854187817e-12;
eta0 = 120 * pi;
a = 0.91e-3 / 2; 
b = 3e-3 / 2;
sigma_Cu = 5.813e7;
er_PTFE = 2.05;
tand = 3e-4;
er = er_PTFE * (1 - 1j*tand);
er1 = real(er);
er2 = -imag(er);

%part 1
f = [0.5 1 5 18 26.5] * 10^9;
w = 2 * pi .* f;
rs = sqrt((w .* u0)/(2 * sigma_Cu));
L = u0/(2*pi) * log(b/a);
C = (2 * pi * er1 *e0)/log(b/a);
R = rs/(2*pi) * (1/a + 1/b);
G = (2 * pi *er2 *e0 .* w)/ log(b/a); 

%part 2 
Z0 = sqrt((R + 1j *L .* w) ./ (G + 1j *C .* w));
y = sqrt((R + 1j * L .* w ).*(G + 1j * C .* w));
Z0(1,2);
y(1,2);

%part 3
f1 = (0.5:0.1:2)*1e9;
w1 = 2*pi.*f1;
Rs1 = sqrt((w1.*u0)./(2*sigma_Cu));
R1  = (Rs1/(2*pi)).*(1/a + 1/b);
G1  = w1 .* C .* tand;
gamma1 = sqrt( (R1 + 1j*L.*w1) .* (G1 + 1j*C.*w1) );
attenuation_factor = real(gamma1);  
loss_np = attenuation_factor                 
loss_db = 8.686 * loss_np

figure('Name','Figure 1: Attenuation');
subplot(2,1,1)
plot(f1*1e-9, loss_np, 'LineWidth',1.5)
grid on; xlabel('Frequency (GHz)'); ylabel('\alpha (Np/m)')
title('Np Attenuation vs Frequency (per meter)')

subplot(2,1,2)
plot(f1*1e-9, loss_db, 'LineWidth',1.5)
grid on; xlabel('Frequency (GHz)'); ylabel('Attenuation (dB/m)')
title('dB Attenuation vs Frequency (per meter)')

%part 4
alpha = real(y);
beta  = imag(y);
att_dB_per_m   = 8.686 * alpha;
att_dB_per_100m= 100 * att_dB_per_m;

%%
%part 5 
Z0_1 = sqrt( (R1 + 1j*L.*w1) ./ (G1 + 1j*C.*w1) );
ZL   = 50;                                     
Gamma_refl = (ZL - Z0_1) ./ (ZL + Z0_1);       
SWR = (1 + abs(Gamma_refl)) ./ (1 - abs(Gamma_refl));
RL_dB = -20*log10(abs(Gamma_refl));

figure('Name','Figure 2: Match Metrics');
subplot(3,1,1);
plot(f1*1e-9, RL_dB, 'LineWidth',1.5);
grid on; xlabel('Frequency (GHz)'); ylabel('RL (dB)');
title('Return Loss vs Frequency (Z_L = 50 \Omega)')

subplot(3,1,2);
plot(f1*1e-9, SWR, 'LineWidth',1.5);
grid on; xlabel('Frequency (GHz)'); ylabel('SWR (-)');
title('SWR vs Frequency')

subplot(3,1,3);
plot(f1*1e-9, abs(Gamma_refl), 'LineWidth',1.5);
grid on; xlabel('Frequency (GHz)'); ylabel('|{\Gamma}|');
title('Reflection Coefficient Magnitude vs Frequency')


%%
%Redesign
f18 = 18e9;  w18 = 2*pi*f18;
Rs18 = sqrt((w18*u0)/(2*sigma_Cu));
R18  = (Rs18/(2*pi))*(1/a + 1/b);
G18  = w18*C*tand;

Z0_18 = sqrt((R18 + 1j*w18*L)/(G18 + 1j*w18*C));
gamma18 = sqrt((R18 + 1j*w18*L)*(G18 + 1j*w18*C));
alpha18 = real(gamma18);

Z0r18  = real(Z0_18);
alpha_c = R18/(2*Z0r18);
alpha_d = G18*Z0r18/2;

k = alpha_c / (0.5*alpha18 - alpha_d);

a_new = k*a   
b_new = k*b   
