% Constants and Setup
c = 299792458;
dk = 4.6;
M_TO_MM = 1000;
dkEff = (dk +1)/2; % 2.8

% PCB dimensions 
pcbThickness = 1.6e-3;
Z0 = 50.0;
f = (500:100:1500)* 1e6;
fmin = f(1); % 0.5 GHz
fmax = f(end); % 1.5 GHz

% Wavelengths
lambda = c./f; 
lambdaEff = lambda .* (1/sqrt(dkEff));
lambdaEff_min = c / (fmin * sqrt(dkEff)); % ~358.2 mm
f_center = (fmin + fmax) / 2; % 1.0 GHz
lambdaEff_center = c / (f_center * sqrt(dkEff)); % ~179.1 mm

% Taper Calculations
lengthFactor = 0.8; 
taperLength = lengthFactor * lambdaEff(1); % 286.6 mm
wmaxFactor = 0.6; 
mouthOpening = wmaxFactor * lambdaEff(1); % 214.9 mm
Wm_m = 0.00302; % Calculated microstrip width (3.02 mm)
microstripWidth = Wm_m;
wminFactor = 0.3; 
throatGap = wminFactor * microstripWidth; % 0.906 mm
A = throatGap / 2;
p = (1/taperLength) * log((mouthOpening / 2) / A); % 44.82 1/m

% --- 8. Cavity and Feed Geometry Estimates (Final Corrected) ---

% Cavity diameter
cavityDiameter = 0.3 * lambdaEff_min; % 0.3 * 358.2 mm = 107.5 mm

% Slotline Feed Length (L_slot_feed / L_Throat)
L_slot_feed = lambdaEff_center / 4; % 179.1 mm / 4 = 44.8 mm

% Backwall offset (L_Backwall)
backWallOffset = lambdaEff_min / 4; % 358.2 mm / 4 = 89.6 mm

% Edge offset (W_Edge_Margin)
edgeOffset = 0.08 * lambdaEff_min % 0.08 * 358.2 mm = 28.6 mm

% Radial stub geometry
stubRadius = 0.25 * lambdaEff_center; % 44.8 mm
stubAngle  = 60; 

% --- Total PCB Dimensions ---
% L_PCB = L_Taper + L_Throat + L_Backwall
antennaLength = taperLength + L_slot_feed + backWallOffset; % 286.6 + 44.8 + 89.6 = 421.0 mm

% W_PCB = W_max + 2 * W_Edge_Margin
antennaWidth = mouthOpening + 2 * edgeOffset; % 214.9 + 2 * 28.6 = 272.1 mm