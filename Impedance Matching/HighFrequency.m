 clear 
   % ZL = 200 - 100i;      % load impedance; HW07 Problem 1: case 1 
    %f0 = 0.5e9;           % matching frequency 
    %f  = [5:10:1000]*1e6; % frequency sweep 
    ZL = 20 - 90i;         % load impedance; HW07 Problem 2: case 2 
    f0 = 3e9;              % matching frequency 
    f  = [5:10:5000]*1e6;  % frequency sweep 
    w0 = 2*pi*f0; 
    w  = 2*pi*f; 
    Z0 = 100;        % TL characterictic mpedance 
    RL = real(ZL); 
    XL = imag(ZL); 
     
    CASE = 1; 
    if real(ZL) < Z0, CASE = 2; end; 
             
    switch (CASE); 
        case 1, 
    B1 = (XL + sqrt(RL/Z0).*sqrt(RL^2+XL^2-Z0*RL))/(RL^2+XL^2); 
    X1 = 1./B1 + XL*Z0/RL -Z0./(B1*RL);    % solution 1 
         
    if X1 >= 0,  % inductor 
        L1 = X1/w0; X1f = L1*w;  
    else        % capacitor 
        C1 = -1/(w0*X1); X1f = -1./(C1*w); 
    end; 
    if B1 >= 0, % capacitor 
        C1 = B1/w0; B1f = C1*w;  
    else        % inductor 
        L1 = -1/(w0*B1); B1f = -1./(L1*w); 
    end; 
    Zeq1 = i*X1f + (1./(i*B1f))*ZL./(1./(i*B1f) + ZL); 
     
    B2 = (XL - sqrt(RL/Z0).*sqrt(RL^2+XL^2-Z0*RL))/(RL^2+XL^2); 
    X2 = 1./B2 + XL*Z0/RL -Z0./(B2*RL);     % solution 2 
     if X2 >= 0, % inductor 
        L2 = X2/w0; X2f = L2*w;  
    else        % capacitor 
        C2 = -1/(w0*X2); X2f = -1./(C2*w); 
        end; 
    if B2 >= 0, % capacitor 
        C2 = B2/w0; B2f = C2*w;  
    else        % inductor 
        L2 = -1/(w0*B2); B2f = -1./(L2*w); 
    end; 
    Zeq2 = i*X2f + (1./(i*B2f))*ZL./(1./(i*B2f) + ZL); 
     
       case 2, 
    X1 = +sqrt(RL*(Z0-RL)) - XL;    % solution 1 
    B1 = +sqrt((Z0-RL)/RL)/Z0; 
     
    if X1 >= 0,  % inductor 
        L1 = X1/w0; X1f = L1*w;  
    else        % capacitor 
        C1 = -1/(w0*X1); X1f = -1./(C1*w); 
    end; 
    if B1 >= 0, % capacitor 
        C1 = B1/w0; B1f = C1*w;  
    else        % inductor 
        L1 = -1/(w0*B1); B1f = -1./(L1*w); 
    end; 
     Zeq1 = (ZL +i*X1f).*(1./(i*B1f))./(ZL + i*X1f + 1./(i*B1f)); 
      
    X2 = -sqrt(RL*(Z0-RL)) - XL;    % solution 2 
    B2 = -sqrt((Z0-RL)/RL)/Z0; 
          
    if X2 >= 0, % inductor 
        L2 = X2/w0; X2f = L2*w;  
    else        % capacitor 
        C2 = -1/(w0*X2); X2f = -1./(C2*w); 
    end; 
    if B2 >= 0, % capacitor 
        C2 = B2/w0; B2f = C2*w;  
    else        % inductor 
        L2 = -1/(w0*B2); B2f = -1./(L2*w); 
    end; 
    Zeq2 = (ZL +i*X2f).*(1./(i*B2f))./(ZL + i*X2f + 1./(i*B2f)); 
              
    end; %% end of switch() 
 
Gamma1 = (Zeq1 - Z0)./(Zeq1 + Z0); %% solution 1 
Gamma2 = (Zeq2 - Z0)./(Zeq2 + Z0); %% solution 2 
 
GdB1 = 20*log10(abs(Gamma1));%% solution 1 in dB 
GdB2 = 20*log10(abs(Gamma2));%% solution 1 in dB 
 
figure(1); 
subplot(1,2,1); 
plot(f/1e9, abs(Gamma1),'r-',f/1e9, abs(Gamma2),'b--','LineW', 2.0); grid on;  
xlabel('Freq.[GHz]'); ylabel('|Gamma|'); 
legend('Case 2-Solution 1','Case 2-Solution 2'); 
 
subplot(1,2,2); 
plot(f/1e9, GdB1,'r-',f/1e9, GdB2,'b--','LineW', 2.0); grid on;  
xlabel('Freq.[GHz]'); ylabel('|Gamma|-dB'); 
legend('Case 2-Solution 1 in dB','Case 2-Solution 2 in dB'); 
AX = axis; 
axis([AX(1:2) -45 0]); 