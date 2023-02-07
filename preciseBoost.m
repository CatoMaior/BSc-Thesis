function [i, iPeak, vOut, vOutPeak] = preciseBoost(i0, vOut0, vIn, R, d, f)

    % boost converter constant parameters
    C = 20e-6;git stt
    L = varL(i0);
    vD = 0;
    RL = 0;
    Ts = 1/f;

    x0 = [i0; vOut0];

    % ON
    A0 = [0, 0; 0, -1/(R*C)];
    b0 = [vIn/L; 0];
    xPeak = expm(A0*d*Ts)*x0 + integral(@(t) expm(A0*t)*b0, 0, d*Ts, 'ArrayValued', true);
    iPeak = xPeak(1);
    vOutPeak = xPeak(2);

    % OFF
    A1 = [0, -1/L; 1/C, -1/(R*C)];
    b1 = [vIn/L; 0];
    x = expm(A1*(1-d)*Ts)*xPeak + integral(@(t) expm(A1*t)*b1, 0, (1-d)*Ts, 'ArrayValued', true);
    i = x(1);
    vOut = x(2);

end

