%NUTL Design 
%using RO4003C
z0 = 50;
dk = 3.38;
tand = 0.0027; % @10GHz
thicknessdk = 0.203e-3; %m

%transmission line formula
u = 
a = 
dkeff = (dk+1)/2 + (dk-1)/2 * (1 + 10*h/2)^-(a*b);
Z0 = z0 / sqrt(dkeff);

