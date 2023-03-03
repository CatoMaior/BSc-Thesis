function [i, iPeak, vOut, vOutPeak] = boost(i0, vOut0, vIn, R, d, f, Lparams)

    x0 = [i0; vOut0];

    Ts = 1/f;

    % [A0, b0, A1, b1] = matrices([vIn; R]);
    
    % boost converter parameters
    C = 20e-6;
    L = @(i) varL(i, Lparams);
    vD = 0;
    RL = 0;

    % ON
    A0 = [-RL/L(i0), 0; 0, -1/(R*C)];
    b0 = [vIn/L(i0); 0];
    Ad0 = eye(size(A0)) + A0.*d*Ts + (A0.*d*Ts)^2/2;
    bd0 = b0.*d*Ts + A0*b0.*(d*Ts)^2/2;
    xPeak = Ad0*x0 + bd0;
    iPeak = xPeak(1);
    vOutPeak = xPeak(2);
    % OFF
    A1 = [-RL/L(iPeak), -1/L(iPeak); 1/C, -1/(R*C)];
    b1 = [(vIn - vD)/L(iPeak); 0];
    Ad1 = eye(size(A1)) + A1.*(1-d)*Ts + (A1.*(1-d)*Ts)^2/2;
    bd1 = b1.*(1-d)*Ts + A1*b1.*((1-d)*Ts)^2/2;
    x = Ad1*xPeak + bd1;
    i = x(1);
    vOut = x(2);

end

