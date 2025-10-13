clc; clear; close all;
%#ok<*NOPTS>
%Constants
c = 299792458;
u0 = 4*pi*10^-7;
e0 = 8.8541878128*e-12
%Vivaldi Antenna Design
%dielectric material FR4
dk = 4.6;
dielectric_width = [] * 1e-6;
dk_effective = 
lossTangent = 
% Calculate the dimensions for a cavity Vivaldi 
f = (500:100:1500)* 1e6;
lambda = c./f; 
taperLength = lambda(1); % using the assumption that L >= lambda @ f0

%throat width calculation
wmax1 = lambda(5) * (1/sqrt(dk));
wmax2 = lamnda(1) * (1/(2*sqrt(dk)));

%exponential taper 
%y = +/-Ae^(px)
wmin = lambda(10) * (1/sqrt(dk));
A = wmin/2; %where wmin is the opening width 
% p = taper rate 





wmaxAvg = 
D = 
substrateThickness = dielectric_width();
antennaLength = 
mouthOpening = 
throatWidth = 
throatLength =
edgeOffset = 
cavityDiameter = 
taperLength 
taperRate = 
backWallOffset = 
microstripWidth = 
stubRadius = 
stubAngle = 