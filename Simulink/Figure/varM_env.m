clear;
close all;
load('varM_env.mat');

figure;

offset = 5;

pks = findpeaks(M10.ScopeData1.signals(3).values);
lws = -findpeaks(-M10.ScopeData1.signals(3).values);
% t = M10.tout;

hold
plot(pks(114-offset:end), "Color", "red");
plot(lws(114-offset:end), "Color", "red");

pks = findpeaks(M20.ScopeData1.signals(3).values);
lws = -findpeaks(-M20.ScopeData1.signals(3).values);
plot(pks(97-offset:end), "Color", "blue");
plot(lws(97-offset:end), "Color", "blue");

pks = findpeaks(M30.ScopeData1.signals(3).values);
lws = -findpeaks(-M30.ScopeData1.signals(3).values);
plot(pks(92-offset:end), "Color", "green");
plot(lws(92-offset:end), "Color", "green");