clear;
clear boostEuler;
clear boostRK;
clear boostRef;
run ../boost_init;

v0 = 0;
d = 0.6;

Lparams = [Lnom, Lsat, sigmaL, IL];
boostParams = [iout, C, Rmos, vD, Rs, Rp];
ni = 3000;
resultEuler = [0; v0; 0; 0];
resultRK = [0; v0; 0; 0];
resultRef = [0; v0; 0];
nEuler = 20;
nRK = 3;

for j=1:ni
    resultEuler = [resultEuler, boostEuler(nEuler, resultEuler(1, end), resultEuler(2, end), vin, 0, d, f, Lparams, boostParams)];
    resultRK = [resultRK, boostRK(nRK, resultRK(1, end), resultRK(2, end), vin, 0, d, f, Lparams, boostParams)];
    resultRef = [resultRef, boostRef(resultRef(1, end), resultRef(2, end), vin, 0, d, f, Lparams, boostParams)];
end
figure;
hold;
plot(resultRef(3, :), resultRef(1, :), "b");
plot(resultEuler(3, :), resultEuler(1, :), "g");
plot(resultRK(4, :), resultRK(1, :), "r");

% d = 0: min(nRK) = 1, min(nEuler) = 10 ma converge lentamente
% d = 0.1: min(nRK) = 10, min(nEuler) = 10
% d = 0.2: min(nRK) = 5, min(nEuler) = 7
% d = 0.3: min(nRK) = 4, min(nEuler) = 10
% d = 0.4: min(nRK) = 3, min(nEuler) = 6
% d = 0.5: min(nRK) = 2, min(nEuler) = 8 ma sottostima parecchio
% d = 0.6: min(nRK) = 3, min(nEuler) = 20 ma sottostima parecchio
% d = 0.7: min(nRK) = 4, min(nEuler) = 25
% d = 0.8: min(nRK) = 2, min(nEuler) = 40
% d = 0.9: min(nRK) = 2, min(nEuler) = 60
% d = 1: min(nRK) = 1, min(nEuler) = 2






