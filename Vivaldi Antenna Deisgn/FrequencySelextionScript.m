clc; clear;
%Lambda based frequency selection 
%Constants
c = 299792458;
u0 = 4*pi*10^-7;
e0 = 8.8541878128*1e-12;
%Environment Parameters
pipeDepth = 28; %inches
pipeSize = 4.5 ; %inches outside diameter
pipeSizeFtToMeters = pipeSize/12 * 0.3048 ; 
%soilPermitivity  
er = (2:1:26);
%free space
f = (100:100:2000)*10^6;
lambda = c./f;
ft = lambda ./ 0.3048;
inch = ft .* 12;  
%soil boundary
velocityInSoil = c ./ (sqrt(er));

%must calculate the wavelegnth based on the velocity of soil for all the
%given permitivities at different frequencies

%waveLengthInSoil = velocityInSoil(1) ./f etc and should sweep all
%velocities(permetivities) for all F maybe a for loop
i = 1; % row1
j = 1; % colum1
fNum = length(f);
v = length(velocityInSoil);
wavelengthInSoil = eye(v,fNum);% initilaze wiht the size of colums = permitivities/velocities
%and rows is frequencies
%for i >= v  (no maybe a while loop)
if i <= v
    while j <= fNum

        wavelengthInSoil(i,j) = velocityInSoil(j) / f(j)
        j =j+1;

    end
   
    i = i+1;
    j=1;
    
end




% do al then do a if j + 1 i reset to 1 then loop break if j > v









