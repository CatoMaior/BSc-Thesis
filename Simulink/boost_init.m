%% Converter parameters
f = 50e3; % Hz
sim_step = 1e-3/f; % s

vin = 5; % V
iout = 1; % A

C = 330e-6; % F
Rmos = 250e-3; % ohm
vD = 0.7; % V

Lnom = 29.5; % uH
Lsat = 4.2; % uH
sigmaL = 6.3649; % A^-1
IL = 2.3285; % A

Rs = 0.0191; % ohm
Rp = 450; % ohm

%% Controller parameters
nu = 1;
ref = 20;
refIdx = 2;
Np = 2;
Nc = 2;
n = Nc*nu;
delta0 = -8*ones(1, n);
startingPoint = 0.5*ones(n, 1);
tau = 1;
K = 7;
