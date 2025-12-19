clc; clear; close all;
format shortEng
% --- Constants
c    = 299792458;                 % m/s
eps0 = 8.8541878128e-12;
mu0  = 4*pi*1e-7;

% --- Stackup / band
dk  = 4.6;                        % FR-4 S1000H
h   = 1.6e-3;                     % substrate thickness (m)
Z0  = 50;                         % microstrip impedance (ohms)
f   = (500:100:1500)*1e6         % Hz sweep
fmin = f(1);                      % 0.5 GHz
fmax = f(end);                    % 1.5 GHz
f0   = 1.0e9;                     % design / center frequency

% --- Effective eps for broad radiator sizing (slot aperture region)
dkEff            = (dk+1)/2;                    % quick first-cut
lambda = c./f
lambdamin = c./fmin; 
lambdaEff        = c ./ (f*sqrt(dkEff));
lambdaEff_min    = c / (fmin*sqrt(dkEff));
lambdaEff_center = c / (f0  *sqrt(dkEff));

% --- Microstrip width (Hammerstad/Jensen) and εeff,ms
Wm          = microstripW(Z0, dk, h);           % meters
eps_eff_ms  = epsEff_microstrip(Wm, h, dk);
lambda_ms0  = c / (f0*sqrt(eps_eff_ms));        % microstrip guided λ at f0

% --- Radiator (exponential Vivaldi)
lengthFactor = 0.8;                              % 0.6–1.0 · λeff@fmin
taperLength  = 500e-3;%lengthFactor * lambdaEff_min;     % meters %changed

wmaxFactor   = 0.6;                              % 0.5–0.8 · λeff@fmin
mouthOpening = 400e-3%wmaxFactor * lambdaEff_min;       % meters % changed

wminFactor   = 0.30;                             % 0.2–0.4 of Wm
throatGap    = wminFactor * Wm                  % meters

A = throatGap/2;
p = (1/taperLength)*log((mouthOpening/2)/A);     % taper rate (1/m)

% --- Cavity-backed feed (cavity fully behind throat)
% Slotline guided wavelength in cavity ≈ free-space (ε≈1)
lambda_sl_min = c / fmin;                        % at low band edge
lambda_sl0    = c / f0;                          % at center freq
backWallOffset = lambda_sl_min/4;                 % quarter-wave to backwall (low band)
edgeOffset     = 0.08 * lambdaEff_min;           % 5–10% λeff margin (width margin)

% Cavity diameter: practical 0.3–0.5 λeff@fmin
cavityDiameter = 0.35 * lambdaEff_min;           % meters

% --- Radial stub (replaces λ/4 straight open stub, on microstrip side)
% Use arc length at mid-radius ≈ λ_ms/4 -> choose radius so arc ≈ λ_ms/4
stubAngle_deg = 60;                               % 45–90° typical
theta         = deg2rad(stubAngle_deg);
midArc        = lambda_ms0/4;                      % target arc length
stubRadius    = midArc / theta;                    % meters

% --- Slotline (throat) length from throat to cavity FRONT
% If you want a specific geometry, set this directly.
% Quarter-wave at f0 in the (air) cavity is a reasonable first cut:
L_slot = lambda_sl0/4;                             % meters

% --- Rear length: max of (slot + cavity + backwall) vs stub projection
L_stub_proj = stubRadius * sin(theta);             % meters
L_rear = max( L_slot + cavityDiameter + backWallOffset, L_stub_proj );

% --- Total board size
L_PCB = taperLength + L_rear;                      % length in meters
W_PCB = max( mouthOpening + 2*edgeOffset, ...
             cavityDiameter + 2*edgeOffset );      % width in meters

% --- Report
M2MM = 1e3;
fprintf('\n--- Vivaldi (0.5–1.5 GHz), FR-4 1.6 mm, 50 Ω feed ---\n');
fprintf('Microstrip width Wm:          %.3f mm\n', Wm*M2MM);
fprintf('ε_eff,ms (50 Ω line):         %.3f\n',  eps_eff_ms);
fprintf('Taper length L_T:             %.1f  mm\n', taperLength*M2MM);
fprintf('Mouth opening W_max:          %.1f  mm\n', mouthOpening*M2MM);
fprintf('Throat gap W_min:             %.3f mm\n', throatGap*M2MM);
fprintf('Taper rate p:                 %.2f  1/m\n', p);

fprintf('\nCavity diameter D:            %.1f  mm\n', cavityDiameter*M2MM);
fprintf('Backwall offset:              %.1f  mm\n', backWallOffset*M2MM);
fprintf('Edge offset:                  %.1f  mm\n', edgeOffset*M2MM);
fprintf('Radial stub radius:           %.1f  mm\n', stubRadius*M2MM);
fprintf('Radial stub angle:            %.0f°\n',   stubAngle_deg);

fprintf('\nSlotline length L_slot:       %.1f  mm\n', L_slot*M2MM);
fprintf('Rear length L_rear:           %.1f  mm\n', L_rear*M2MM);
fprintf('Total PCB length L_PCB:       %.1f  mm\n', L_PCB*M2MM);
fprintf('Total PCB width  W_PCB:       %.1f  mm\n\n', W_PCB*M2MM);

% =========================
% Helpers
% =========================
function W = microstripW(Z0, er, h)
    % Hammerstad/Jensen closed form for W given Z0, er, h.
    A = Z0/60*sqrt((er+1)/2) + (er-1)/(er+1)*(0.23+0.11/er);
    Wh_narrow = 8*exp(A)/(exp(2*A)-2);             % W/h <= 2
    if Wh_narrow <= 2
        W = Wh_narrow*h; 
        return;
    end
    % Wide-line branch
    B = (377*pi)/(2*Z0*sqrt(er));
    Wh_wide = (2/pi)*(B - 1 - log(2*B-1) + ...
              (er-1)/(2*er)*(log(B-1)+0.39-0.61/er));
    W = Wh_wide*h;
end

function ee = epsEff_microstrip(W,h,er)
    % Hammerstad/Jensen effective permittivity for microstrip
    u  = W/h;
    F  = 1 + 12/u;
    ee0 = (er+1)/2 + (er-1)/2*(1./sqrt(F));
    if u > 1
        ee = ee0;
    else
        % small-width tweak
        ee = ee0 - 0.217*(er-1)/er * (1 - 1./sqrt(F));
    end
end
