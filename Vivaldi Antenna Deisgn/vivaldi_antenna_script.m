clc; clear; close all;
%vivaldi design 
%dielectric material
%RO4003C
dk1 = 3.38; %+/- 0.05 
dw1 = [203 305 406 508 813 1524] * 1e-6;
%RO4350B
dk2 = 3.48; % +/- 0.05 sidenote ()
dk2Eff = (dk2 + 1) / 2; 
% Calculate the dimensions for a cavity Vivaldi 
f = (150:50:450)* 1e6;
c = 3 * 10^8;
lambda = c./f; 
taperLDraft = lambda(1);
wmax1 = lambda(4) * (1 / sqrt(dk1));
wmax2 = (lambda(1) * 1 / sqrt(dk1) / 2);
wmaxAvg = (wmax1 + wmax2) / 2;
D = lambda(7) / (4 * sqrt(dk2Eff)); 


%Antenna Length 




substrateThickness = dw1(4)
antennaLength = 0
mouthOpening = wmaxAvg
throatWidth = 0
throatLength =
edgeOffset = 0
cavityDiameter = D
taperLength =taperLDraft
taperRate = 0
backWallOffset = 0
microstripWidth = 0
stubRadius = 0
stubAngle = 0