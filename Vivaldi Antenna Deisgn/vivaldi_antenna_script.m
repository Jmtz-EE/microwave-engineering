clc; clear; close all;
%#ok<*NOPTS>
%Constants
c = 299792458;
u0 = 4*pi*10^-7;
e0 = 8.8541878128*1e-12;
%Vivaldi Antenna Design
%dielectric material FR4 S1000H @ 1GHz
dk = 4.6;
%dielectricWidth = [] * 1e-6;
dkEff = (dk +1)/2;
tanD = 0.011;
%PCB dimensions 
pcbThickness = 1.6e-3;
CuThickness = 1; %in oz

% Calculate the dimensions for a cavity Vivaldi 
f = (500:100:1500)* 1e6;
lambda = c./f; 
lambdaEff = lambda .* (1/sqrt(dkEff));
taperLength = lambdaEff(1) % using the assumption that L >= lambda @ f0
%throat width calculation
wmax1 = lambda(5) * (1/sqrt(dkEff));
wmax2 = lambda(11) * (1/(2*sqrt(dkEff)));
wmaxAvg = (wmax1 + wmax2)/ 2
%exponential taper 
%y = +/-Ae^(px)
wmin = lambda(1) * (1/sqrt(dk))
A = wmin/2 %where wmin is the opening width 
% p = taper rate 
p = (1/taperLength) * log(wmaxAvg/wmin)
%%
D = 
substrateThickness = dielectricWidth();
antennaLength = 
mouthOpening = 
throatWidth = 
throatLength =
edgeOffset = (boardwidth - mouthopening) / 2;
cavityDiameter = 
taperLength 
taperRate = 
backWallOffset = 
microstripWidth = 
stubRadius = 
stubAngle = 