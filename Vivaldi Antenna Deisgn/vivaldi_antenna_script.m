clc; clear; close all;
%#ok<*NOPTS>

%Constants
c = 299792458;
u0 = 4*pi*10^-7;
e0 = 8.8541878128*1e-12;

%dielectric material FR4 S1000H @ 1GHz
dk = 4.6;
M_TO_MM = 1000; % Meter to millimeter conversion
dkEff = (dk +1)/2;
tanD = 0.011;
%PCB dimensions 
pcbThickness = 1.6e-3;
Z0 = 50.0;

% Calculate the dimensions  
f = (500:100:1500)* 1e6;
fmin = f(1);
fmax = f(end);
lambda = c./f; 
lambdaEff = lambda .* (1/sqrt(dkEff));

%%taperLength = lambdaEff(1) % using the assumption that L >= lambda @ f0
%%ignore this i am now using assumption that it is 0.6 - 1.0 the lambda @
%%fo
lengthFactor = 0.8; 
taperLength = lengthFactor * lambdaEff(1);

%throat width 
wmaxFactor = 0.6; %assumption it should be  0.5-0.8
mouthOpening = wmaxFactor * lambdaEff(1);

%microstrip width 
Wm_m = calculateMicrostripWidth(Z0, dk, pcbThickness);
microstripWidth = Wm_m;

%wmin defined as the slotline width 
wminFactor = 0.3; % rule of thumb 0.2-0.4 
throatGap = wminFactor * microstripWidth;

%exponential taper
% y = +/-A * exp(p*x) 
% A: The y-coordinate at x=0 (half the throat gap)
A = throatGap / 2;
% p: Taper rate calculated using boundary conditions (x=L, y=Wmax/2)
% p = (1/L) * log( (Wmax/2) / A )
p = (1/taperLength) * log((mouthOpening / 2) / A);
taperRate = p;



%--- 8. Cavity and Feed Geometry Estimates ---
% Effective wavelength at fmin
lambdaEff_min = c / (fmin * sqrt(dkEff));

% Cavity diameter (dominates low freq limit)
cavityDiameter = 0.8 * lambdaEff_min;         % ~0.7–1.0 λeff

% Backwall offset (distance from slot throat to cavity bottom)
backWallOffset = lambdaEff_min / 4;           % Quarter-wave reflector spacing

% Edge offset (distance from slot to cavity sidewall)
edgeOffset = 0.08 * lambdaEff_min;            % 5–10% of λeff

% Radial stub geometry (balun)
stubRadius = 0.25 * lambdaEff_min;            % Quarter-wave stub radius
stubAngle  = 60;                              % degrees; can tune 45–90°

% Full antenna board length (including cavity & stub region)
antennaLength = taperLength + backWallOffset; % total PCB length

% For documentation
fprintf('\n--- Vivaldi Radiator Geometry (0.5 GHz - 1.5 GHz) ---\n');
fprintf('Taper Length (L_T):\t\t%.1f mm\n', taperLength*M_TO_MM);
fprintf('Mouth Opening (W_max):\t\t%.1f mm\n', mouthOpening*M_TO_MM);
fprintf('Throat Gap (W_min):\t\t%.3f mm\n', throatGap*M_TO_MM);
fprintf('Microstrip Width (W_m, 50Ohm):\t%.3f mm\n', microstripWidth*M_TO_MM);
fprintf('Taper Rate (p):\t\t\t%.2f (1/m)\n', taperRate);
fprintf('\n--- Cavity-Backed Parameters ---\n');
fprintf('Cavity Diameter (D): %.1f mm\n', cavityDiameter*1e3);
fprintf('Backwall Offset: %.1f mm\n', backWallOffset*1e3);
fprintf('Edge Offset: %.1f mm\n', edgeOffset*1e3);
fprintf('Stub Radius: %.1f mm | Stub Angle: %.0f°\n', stubRadius*1e3, stubAngle);
fprintf('Total Antenna Length (L_total): %.1f mm\n', antennaLength*1e3);

%---------------------------------------------------
%--- Missing Slotline and Cavity Width Estimates ---
%---------------------------------------------------
f_center = (fmin + fmax) / 2;
lambdaEff_center = c / (f_center * sqrt(dkEff));

% 1. Slotline Feed Length (L_slot_feed)
% Assumed quarter-wave length from the throat (beginning of taper)
% to the balun junction (where the radial stub is)
L_slot_feed = lambdaEff_center / 4; % ~0.25 * lambda_eff @ f_center

% 2. Cavity/Board Width (W_cavity)
% Based on mouth opening + 2 * edge offsets
W_cavity = mouthOpening + 2 * edgeOffset;

% Update the total board length to include the feed section
% The feed section is from the stub junction to the back wall
L_feed_to_backwall = backWallOffset; % The distance the back reflector is from the throat
% Total antenna length calculation is fine, but we can add L_slot_feed
% for context, assuming the throat is the reference point (x=0)
fprintf('\n--- Feed & Board Geometry ---\n');
fprintf('Slotline Feed Length (L_slot_feed): %.1f mm\n', L_slot_feed*M_TO_MM);
fprintf('Cavity Width (W_cavity): %.1f mm\n', W_cavity*M_TO_MM);
fprintf('Feed to Backwall Distance: %.1f mm\n', L_feed_to_backwall*M_TO_MM);
fprintf('----------------------------------------\n');

%Microstrip Line Calculator 
function Wm = calculateMicrostripWidth(Z0, er, h)
    % Calculates W/h ratio for a 50 Ohm line using closed-form approximations.
    % This implementation uses the formulas adapted from Wheeler/Hammerstad-Jensen.

    % Define W/h threshold for approximation methods (usually 2)
    Wh_threshold = 2.0;

    % 1. Calculate the required W/h for the W/h > 2 case (Wide Line, Z0 < 50)
    % This is usually more accurate around 50 Ohms on FR4
    
    % Term A
    Z0_prime = Z0 * sqrt( (er+1)/2 ) + (er-1) / (er+1) * (0.23 + 0.11/er);
    A_val = 59.952 / Z0_prime; % 377 / (2 * Z0_prime)
    
    % Term B (Ratio is related to A_val)
    B_val = 0;

    if A_val > 1.87
        % Wide line approximation (W/h > 2.0)
        B_val = (377*pi) / (2 * Z0 * sqrt(er));
        Wh_ratio = (2/pi) * (B_val - 1 - log(2*B_val - 1) + ...
                   (er - 1) / (2*er) * (log(B_val - 1) + 0.39 - 0.61/er));
    else
        % Narrow line approximation (W/h <= 2.0)
        A_val = Z0/60 * sqrt((er+1)/2) + (er-1)/(er+1) * (0.23 + 0.11/er);
        Wh_ratio = 8 * exp(A_val) / (exp(2*A_val) - 2);
    end

    Wm = Wh_ratio * h; % Convert W/h to actual width (meters)
end

% --- Circular Cavity Parameters ---
lambdaEff_min = c / (fmin * sqrt(dkEff));
lambdaEff_center = c / ( ((fmin+fmax)/2) * sqrt(dkEff) );

cavityDiameter = 0.3 * lambdaEff_min;  % Circular cavity diameter
backWallOffset = lambdaEff_min / 4;    % Distance from slotline to backwall
stubRadius     = lambda_center / 4; % Radial stub
stubAngle      = 60;                   % Degrees (design-tunable)
throatLength   = lambdaEff_center / 4; % Feed transition length

fprintf('\n--- Circular Cavity-Backed Feed ---\n');
fprintf('Cavity Diameter (D): %.1f mm\n', cavityDiameter*1e3);
fprintf('Backwall Offset: %.1f mm\n', backWallOffset*1e3);
fprintf('Radial Stub Radius: %.1f mm\n', stubRadius*1e3);
fprintf('Stub Angle: %.0f°\n', stubAngle);
fprintf('Throat Length: %.1f mm\n', throatLength*1e3);
% Effective wavelength at fmin and fcenter
lambdaEff_min = c / (fmin * sqrt(dkEff));
f_center = (fmin + fmax) / 2;
lambdaEff_center = c / (f_center * sqrt(dkEff));

% --- 8. Cavity and Feed Geometry Estimates ---

% Cavity diameter (dominates low freq limit)
cavityDiameter = 0.3 * lambdaEff_min;         % Corrected factor: ~0.3 λeff (as discussed)

% Slotline Feed Length (L_slot_feed) - NEW TERM ADDED
% This is the distance from the throat (beginning of taper) to the cavity center.
L_slot_feed = lambdaEff_center / 4;           % Quarter-wave section for transition balun

% Backwall offset (L_Backwall - distance from cavity center to board edge)
backWallOffset = lambdaEff_min / 4;           % Quarter-wave reflector spacing at fmin

% Edge offset (W_Edge_Margin - distance from mouth edge to board edge)
edgeOffset = 0.08 * lambdaEff_min;            % 5–10% of λeff

% Radial stub geometry (balun)
stubRadius = 0.25 * lambdaEff_center;         % Quarter-wave stub radius (using center freq)
stubAngle  = 60;                              % degrees; can tune 45–90°

% --- Total PCB Dimensions ---

% Total Antenna Length (L_PCB)
% L_PCB = L_Taper + L_Throat + L_Backwall
antennaLength = taperLength + L_slot_feed + backWallOffset; % CORRECTED CALCULATION

% Total Antenna Width (W_PCB)
% W_PCB = W_max + 2 * W_Edge_Margin
antennaWidth = mouthOpening + 2 * edgeOffset; % NEW BOARD WIDTH CALCULATION
% For documentation
fprintf('\n--- Vivaldi Radiator Geometry (0.5 GHz - 1.5 GHz) ---\n');
% ... (Taper parameters remain the same) ...
fprintf('\n--- Feed & Board Geometry ---\n');
fprintf('Slotline Feed Length (L_Throat): %.1f mm\n', L_slot_feed*M_TO_MM);
fprintf('Cavity Diameter (D): %.1f mm\n', cavityDiameter*1e3);
fprintf('Backwall Offset (L_Backwall): %.1f mm\n', backWallOffset*1e3);
fprintf('Edge Offset (W_Margin): %.1f mm\n', edgeOffset*1e3);
fprintf('Total Antenna Length (L_PCB): %.1f mm\n', antennaLength*1e3);
fprintf('Total Antenna Width (W_PCB): %.1f mm\n', antennaWidth*1e3);
fprintf('----------------------------------------\n');