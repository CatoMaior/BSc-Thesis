boost_init;
d = 0.5;
Lparams = [Lnom, Lsat, sigmaL, IL];
boostParams = [iout, C, Rmos, vD, Rs, Rp];
ni = 100;
result = [0;5;0;0];
clear boostTest;
for j=1:ni
    result = [result, boostTest(result(1, end), result(2, end), vin, 0, d, f, Lparams, boostParams)];
end
figure
plot(result(3, :), result(1, :));
figure
plot(result(3, :), result(4, :));