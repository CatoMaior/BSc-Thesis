function [simResult, L] = boostTest(i0, vOut0, vIn, R, d, f, Lparams, boostParams)

    x0 = [i0; vOut0];

    Ts = 1/f;
    
    persistent initialTOn;
    if isempty(initialTOn)
        initialTOn = 0;
    end
        
    % boost converter parameters
    iout = boostParams(1);
    C = boostParams(2);
    Rmos = boostParams(3);
    vD = boostParams(4);
    Rs = boostParams(5);
    Rp = boostParams(6);

    nPoints = 20;

    nOn = floor(nPoints*d);
    xOn = zeros(3, nOn + 1);
    LOn = zeros (1, nOn);
    xOn(:, 1) = [i0; vOut0; 0];
    % ON
    for i  = 1:nOn
        vL = vIn - Rs*xOn(1, i);
        L = @(i) varL(i - vL/Rp, Lparams);
        LOn(i) = L(xOn(1, i));
        A0 = [-Rp*(Rs + Rmos)/(L(xOn(1, i))*(Rp + Rs + Rmos)), 0; 0, 0];
        b0 = [Rp*vIn/(L(xOn(1, i))*(Rp + Rs + Rmos)); -iout/C];

        % Ad0 = eye(size(A0)) + A0.*d*Ts/nOn + (A0.*d*Ts/nOn)^2/2;
        % bd0 = b0.*d*Ts/nOn + A0*b0.*(d*Ts/nOn)^2/2;
        Ad0 = eye(size(A0)) + A0.*d*Ts/nOn;
        bd0 = b0.*d*Ts/nOn;

        xOn(1:2, i+1) = Ad0*xOn(1:2, i) + bd0;
        xOn(3, i+1) = (i*d/nOn + initialTOn)*Ts;
    end
    % OFF
    nOff = nPoints - nOn;
    LOff = zeros (1, nOff);
    xOff = zeros(3, nOff + 1);
    xOff(1:2, 1) = xOn(1:2, end);
    for i=1:nOff
        vL = vIn - xOn(2, i) - vD - Rs*xOn(1, i);
        L = @(i) varL(i - vL/Rp, Lparams);
        LOff(i) = L(xOff(1, i));
        A1 = [
            -Rs*Rp/L(xOff(1, i)), -Rp/L(xOff(1, i));
            Rp/C, -1/C
        ]/(Rs + Rp);

        b1 = [Rp*(vIn - vD)/L(xOff(1, i)); (vIn - vD - iout*(Rs + Rp))/C]/(Rs + Rp);
        
        % Ad1 = eye(size(A1)) + A1.*(1-d)*Ts/nOff + (A1.*(1-d)*Ts/nOff)^2/2;
        % bd1 = b1.*(1-d)*Ts/nOff + A1*b1.*((1-d)*Ts/nOff)^2/2;
        Ad1 = eye(size(A1)) + A1.*(1-d)*Ts/nOff;
        bd1 = b1.*(1-d)*Ts/nOff;
        xOff(1:2, i+1) = Ad1*xOff(1:2, i) + bd1;
        xOff(3, i+1) = (d + i*(1 - d)/nOff + initialTOn)*Ts;
    end
    simResult = [xOn(:, 2:end), xOff(:, 2:end); LOn, LOff];
    initialTOn = initialTOn + 1;
end

