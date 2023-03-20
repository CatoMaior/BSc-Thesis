%% Converter parameters
f = 50e3; % Hz

vin = 3; % V
iout = 0.5; % A

C = 330e-6; % F
Rmos = 250e-3; % ohm
vD = 0.7; % V

Lnom = 29.5; % uH
Lsat = 4.2; % uH
sigmaL = 6.3649; % A^-1
IL = 2.3285; % A

Rs = 0.0191; % ohm
Rp = 450; % ohm

tc = 1e-3;

%% Controller parameters
nu = 1;
ref = 3;
refIdx = 2;
Np = 3;
Nc = 2;
n = Nc*nu;
delta0 = -8*ones(1, n);
startingPoint = 0.5*ones(n, 1);
nPoints = 10;
tau = 1;
K = 10;