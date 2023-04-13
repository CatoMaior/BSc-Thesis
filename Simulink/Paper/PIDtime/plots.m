figure;
plot(simResult.vout);
hold;
load('mpcRes.mat');
plot(out.voutMPC, "r")
fplot(@(t) ref + (t > tStep)*(ref2 - ref), [0, ts], "--");