close all
clear

%% Initialization

% number of state variables
nx = 2;

% number of input variables
nu = 1;

% number of parameters
npar = 2;

% number of reference states
nref = 1;

% index of reference states
refIdx = 2;

% prediction horizon
Np = 2;

% control horizon
Nc = 2;

% number of optimization variables
n = Nc*nu;

% intial state
x0 = [0; 0];

% initial parameters
par0 = [10; 4];

% initial reference states
ref0 = 15;

% simulation time
tf = 2e-3;

% update time
T = 1/50e3;

%% System simulation

% simulation steps
nt = fix(tf / T);

% state
x = zeros(nx, nt);
x(:, 1) = x0;

% input
u = zeros(nu, nt);

% parameters
par = repmat(par0, 1, nt);

% reference state
ref = [repmat(15, 1, ceil(nt/2)), repmat(20, 1, floor(nt/2))];

% starting point
startingPoint = 0.5*ones(n, 1);

% initial frame size
delta0 = -8*ones(1, n);

% frame size update
tau = 1;

% number of iteration
K = 7;

% cost at starting position
cost = 0;

% number of samples every T seconds
nSamples = 20;

xPeak = zeros(nx, nt);

xForPlot = zeros(2, nSamples*nt);

for i = 1 : nt

    [opt, delta] = MPCwithMADS(startingPoint, x(:, i), par(:, i), ref(:, i), refIdx, 1/T, Np, Nc, delta0, tau, K);

    cost = costFunction(opt, x(:, i), par(:, i), ref(:, i), refIdx, 1/T, Np, Nc);
    disp(['it: ', num2str(i), '/', num2str(nt)])
    disp(['cost = ', num2str(cost)])
    disp(" ")

    u(:, i) = opt(1:nu);

    startingPoint = shiftOpt(opt, nu);

    [x(1, i+1), xPeak(1, i), x(2, i+1), xPeak(2, i), denseX] = boost(x(1, i), x(2, i), par(1, i), par(2, i), u(:, i), 1/T, true, nSamples);
    xForPlot(:, (i-1)*nSamples + 1:i*nSamples) = denseX;

end

%% Plot

% plot states
% j = 1;
tx = zeros(1, nt*nSamples);
refx = zeros(1, nt*nSamples);
for i = 1 : nt*nSamples
    tx(i) = T*i/nSamples;
    refx(i) = ref(floor((i-1)/nSamples) + 1);
end
figure
subplot(3, 1, 1);
hold on;
% plot(tx, iSwitch, 'b');
plot(tx, xForPlot(1, :), 'b');
xlabel('t [s]');
ylabel('i [A]');
subplot(3, 1, 2);
hold on;
plot(tx, xForPlot(2, :), 'b');
stairs(tx, refx, 'r--');
xlabel('t [s]');
ylabel('v_{out} [V]');

% plot controls
subplot(3, 1, 3);
stairs(0:T:T*(nt-1), u, 'b');
xlabel('t [s]');
ylabel('d');

% plot parameters
% figure
% subplot(2, 1, 1);
% plot(0:T:T*(nt-1), par(1, :), 'b');
% xlabel('t [s]');
% ylabel('v_{in} [V]');
% subplot(2, 1, 2);
% plot(0:T:T*(nt-1), par(2, :), 'b');
% xlabel('t [s]');
% ylabel('R_{load} [\Omega]');