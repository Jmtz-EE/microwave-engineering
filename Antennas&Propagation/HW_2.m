%Problem 1: Given the known E and H, find the normalized field pattern
%F(thetha, phi) and normalized power pattern P(theta, phi) for an ideal dipole. 

thetha = linspace(0,360,361); 
F = abs(sind(thetha)); 
P = F.^2 ; 

Pdb = 10 * log10(P); 
Fdb = 20 * log10(F); 

% Plot them out in an appropriate way using MATLAB. 
% There arw 4 common pattern plot formats 

%Polar Linear

%Polar Logarithmic

%Rectangular Linear Normalized Field Pattern 
figure;
plot(thetha, F);
grid("on");
title("Rectangular Linear");
xlabel("Angle, degrees");
ylabel("Normalized Field Pattern"); 

%Rectangular Logarithmic Normalized Field Pattern 
figure; 
plot(thetha, Fdb);
grid("on");
title("Rectangular Logarithmic");
xlabel("Angle, degrees");
ylabel("Normalized Field Pattern dB"); 

%Rectangular Linear Normalized Power Pattern 
figure; 
plot(thetha, P);
grid("on");
title("Rectangular Linear Power Pattern");
xlabel("Angle, degrees");
ylabel("Normalized Power Pattern"); 

%Rectangular Logarithmic Normalized Power Pattern 
figure; 
plot(thetha, Pdb);
grid("on");
title("Rectangular Logarithmic Power Pattern");
xlabel("Angle, degrees");
ylabel("Normalized Field Pattern dB"); 


%%
%Problem 2: Derive an expression for the wave impedance (E/H) for an ideal
%dipole. Evaluate and plot this equation for Br =  0, 4, 8, 10, 16, 20.
%Note that the value for Br = 10(r =1.6lambda) compared to the intrinsic
%impedance of free space
u = 4*pi*10^-7; 
e = 8.854 * 10 ^- 12; 
%B = w * sqrt(u*e); inverse to find w from given 
%r is the 
%Br = B * r || NOTE that r/lambda =  Br/2pi
Br = [0, 4, 8, 10, 16, 20];
E = w * u; 
H = Br; 
WaveImpedance = E./H ; 

plot(length(WaveImpedance), WaveImpedance); 


%note: so the phase constant/ wave number only affects the magnetic field?



%%
% Problem 2: Wave impedance of an ideal dipole
eta = 120*pi;

% beta*r = 0 is singular, so evaluate the positive values
br = [4 8 10 16 20];

Z = eta * (br.^2 ./ (1 + br.^2) ...
    - 1i ./ (br .* (1 + br.^2)));

% Display results
disp('    beta*r       Real(Z)       Imag(Z)');
disp([br.' real(Z).' imag(Z).']);

% Plot real and imaginary parts separately
figure;

subplot(2,1,1);
plot(br, real(Z), 'o-');
hold on;
yline(eta, '--');
grid on;
xlabel('\beta r');
ylabel('Real impedance (\Omega)');
legend('Real(Z)', '\eta_0');
title('Ideal Dipole Wave Impedance');

subplot(2,1,2);
plot(br, imag(Z), 'o-');
grid on;
xlabel('\beta r');
ylabel('Imaginary impedance (\Omega)');

%% 
% Problem 3: Use MATLAB to plot out the radiation pattern of a uniform line source antenna.
% Problem 3: Uniform Line Source Radiation Pattern

theta = linspace(0,360,361);
betaL = [2 4 6];

for k = 1:length(betaL)

    u = (betaL(k)/2) * cosd(theta);

    % Pattern factor sin(u)/u
    factor = ones(size(u));
    nonzero = abs(u) > 1e-12;
    factor(nonzero) = sin(u(nonzero)) ./ u(nonzero);

    % Normalized field magnitude
    F = abs(sind(theta) .* factor);

    % Decibel pattern, with a -40 dB plotting floor
    Fdb = 20 * log10(max(F, 0.01));

    % Polar Linear
    figure;
    polarplot(deg2rad(theta), F);
    title(['Uniform Line Source: beta L = ', num2str(betaL(k))]);
    rlim([0 1]);

    % Rectangular Decibel
    % Use 0 to 180 degrees for spherical theta
    figure;
    plot(theta(1:181), Fdb(1:181));
    grid on;
    xlabel('\theta (degrees)');
    ylabel('Normalized Field Pattern (dB)');
    title(['Uniform Line Source: beta L = ', num2str(betaL(k))]);
    xlim([0 180]);
    ylim([-40 0]);

end