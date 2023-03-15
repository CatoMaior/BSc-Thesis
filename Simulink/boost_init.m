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

% Lnom = 20; % uH
% Lsat = 0.1; % uH
% sigmaL = 0.5; % A^-1
% IL = 10; % A
% 
% Rs = 0.02; % ohm
% Rp = 400; % ohm

%% Controller parameters
nu = 1;
ref = 5;
refIdx = 2;
Np = 5;
Nc = 2;
n = Nc*nu;
delta0 = -8*ones(1, n);
startingPoint = 0.5*ones(n, 1);
tau = 1;
K = 50;
