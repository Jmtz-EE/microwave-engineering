clc; clear;
%Lambda based frequency selection 
%Constants
c = 3*e8;
%Environment Parameters
pipeDepth = 28; %inches
pipeSize = 4 ; %inches
pipeSizeFttoM = pipeSize/12 * 0.3048 ; 
pipe
%soilPermitivity = 
%soilPermeability = 
er = [4:2:26];
%free space 
f = (100:100:4400)*10^6;
lambda = c./f;
ft = lambda ./ 0.3048;
inch = ft .* 12;
%soil boundary 
velocityInSoil = c ./ (sqrt(er));

for i << length(f)
i = 0 
if 
lambdaSoil = velocityInSoil ./ f(i) ;


