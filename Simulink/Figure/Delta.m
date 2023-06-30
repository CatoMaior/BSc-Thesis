f = 50e3; % Hz

vin = 3; % V
iout = 0.5; % A

C = 330e-6; % F
Rmos = 250e-3; % ohm
vD = 0.7; % V

% new inductor parameters
Lnom = 35.9848; % uH
Lsat = 0.5340; % uH
sigmaL = 1.1704; % A^-1
IL = 2.0973; % A
Lparams = [Lnom Lsat sigmaL IL];
Rs = 0.0462; % ohm
Rp = 1.7722e3; % ohm
RL = [Rs, Rp];

tc = 1e-3;

%% Simulation parameters
ts = 1.5e-2;
tStep = 0.8e-2;

%% Controller parameters
nu = 1;
ref = 5;
ref2 = 7;
refIdx = 2;
Np = 5;
Nc = 2;
n = Nc*nu;
delta0 = -8*ones(1, n);
startingPoint = 0.5*ones(n, 1);
nPoints = 20;
tau = 1;
K = 10;

boostParams = [iout, C, Rmos, vD, Rs, Rp, nPoints];

u = [0.63, 0.665, 0.67];
t = [];
for i=1:length(u)
    t = [t, i-1, i - 1 + u(i)]; %#ok<AGROW>
end
t = [t, length(u)];

[i, iPeak, vOut, vOutPeak] = predictBoost(1, 7, 3, 0, f, u, 3, 3, Lparams, boostParams);

i_arr = [];
v_arr = [];
for j=1:length(i) - 1
    i_arr = [i_arr, i(j), iPeak(j)]; %#ok<AGROW>
    v_arr = [v_arr, vOut(j), vOutPeak(j)]; %#ok<AGROW>
end
i_arr = [i_arr, i(end)];
v_arr = [v_arr, vOut(end)];
v_avg = [];
for j=1:length(vOutPeak)
    v_avg = [v_avg, (vOut(j) + vOutPeak(j))/2]; %#ok<AGROW>
end

close all;

plot(t, v_arr, '-.o', "LineWidth", 0.1 , "MarkerEdgeColor", "red", "MarkerFaceColor", "red");
hold;
plot(t, 7.008 * ones(length(v_arr)), "--", "Color", "black");
stairs(0:3, [v_avg, v_avg(end)] );