clc; clear;

% Constants
c  = 299792458;
mu0 = 4*pi*1e-7;
eps0 = 8.8541878128e-12;

% Environment
pipeDepth_in = 28;      % inches
pipeSize_in  = 4.5;     % inches OD

% Sweeps
er = (2:1:26).';                 % (v x 1) column vector
f  = (100:100:2000)*1e6;         % (1 x fNum)
w  = 2*pi*f;

% Free-space wavelength (1 x fNum)
lambda0 = c ./ f;                 % meters
lambda0_in = lambda0 * 39.3701;   % inches

% Velocity in soil (v x 1)
v_soil = c ./ sqrt(er);

% Wavelength in soil (v x fNum)
lambda_soil = v_soil * (1./f);        % meters
lambda_soil_in = lambda_soil * 39.3701;
