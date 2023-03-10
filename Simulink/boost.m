function [i, iPeak, vOut, vOutPeak] = boost(i0, vOut0, vIn, R, d, f, Lparams, boostParams)

    x = [i0; vOut0];

    Ts = 1/f;
    
    % boost converter parameters
    iout = boostParams(1);
    C = boostParams(2);
    Rmos = boostParams(3);
    vD = boostParams(4);
    Rs = boostParams(5);
    Rp = boostParams(6);

    nPoints = 20;

    % ON
    nOn = floor(nPoints*d);
    for i  = 1:nOn
        vL = vIn - Rs*x(1);
        L = @(i) varL(i - vL/Rp, Lparams);
        A0 = [-Rp*(Rs + Rmos)/(L(x(1))*(Rp + Rs + Rmos)), 0; 0, 0];
        b0 = [Rp*vIn/(L(x(1))*(Rp + Rs + Rmos)); -iout/C];
        % Ad0 = eye(size(A0)) + A0.*d*Ts/nOn + (A0.*d*Ts/nOn)^2/2;
        % bd0 = b0.*d*Ts/nOn + A0*b0.*(d*Ts/nOn)^2/2;
        Ad0 = eye(size(A0)) + A0.*d*Ts/nOn;
        bd0 = b0.*d*Ts/nOn;
        x = Ad0*x + bd0;
    end
    iPeak = x(1);
    vOutPeak = x(2);
    % OFF
    nOff = nPoints - nOn;
    for i=1:nOff
        vL = vIn - x(2) - vD - Rs*x(1);
        L = @(i) varL(i - vL/Rp, Lparams);
        A1 = [
            -Rs*Rp/L(x(1)), -Rp/L(x(1));
            Rp/C, -1/C
        ]/(Rs + Rp);
        b1 = [Rp*(vIn - vD)/L(x(1)); (vIn - vD - iout*(Rs + Rp))/C]/(Rs + Rp);
        % Ad1 = eye(size(A1)) + A1.*(1-d)*Ts/nOff + (A1.*(1-d)*Ts/nOff)^2/2;
        % bd1 = b1.*(1-d)*Ts/nOff + A1*b1.*((1-d)*Ts/nOff)^2/2;
        Ad1 = eye(size(A1)) + A1.*(1-d)*Ts/nOff;
        bd1 = b1.*(1-d)*Ts/nOff;
        x = Ad1*x + bd1;
    end
    i = x(1);
    vOut = x(2);
end


