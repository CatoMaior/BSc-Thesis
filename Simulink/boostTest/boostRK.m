function [simResult] = boostRK(nPoints, i0, vOut0, vIn, R, d, f, Lparams, boostParams)
    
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

    x = [i0; vOut0];

    % ON
    nOn = floor(nPoints*d);
    xOn = [;];
    LOn = [];
    tOn = [];
    h = d*Ts/nOn;
    for i  = 1:nOn
        vL = vIn - Rs*x(1);
        L = @(i) varL(i - vL/Rp, Lparams);

        A0 = @(x) [-Rp*(Rs + Rmos)/(L(x(1))*(Rp + Rs + Rmos)), 0; 0, 0];
        b0 = @(x) [Rp*vIn/(L(x(1))*(Rp + Rs + Rmos)); -iout/C];

        k1 = A0(x)*x + b0(x);
        k2 = A0(x + k1*h/2)*(x + k1*h/2) + b0(x + k1*h/2);
        k3 = A0(x + k2*h/2)*(x + k2*h/2) + b0(x + k2*h/2);
        k4 = A0(x + k3*h)*(x + k3*h) + b0(x + k3*h);

        x = x + h/6*(k1 + 2*k2 + 2*k3 + k4);
        xOn = [xOn, x];
        tOn = [tOn, (i*d/nOn + initialTOn)*Ts];
        LOn = [LOn, L(x(1))];
    end
    % OFF
    nOff = nPoints - nOn;
    xOff = [;];
    LOff = [];
    tOff = [];
    h = (1 - d)*Ts/nOff;
    for i=1:nOff
        vL = vIn - x(2) - vD - Rs*x(1);
        L = @(i) varL(i - vL/Rp, Lparams);

        A1 = @(x) [
            -Rs*Rp/L(x(1)), -Rp/L(x(1));
            Rp/C, -1/C
        ]/(Rs + Rp);
        b1 = @(x) [Rp*(vIn - vD)/L(x(1)); (vIn - vD - iout*(Rs + Rp))/C]/(Rs + Rp);
        
        k1 = A1(x)*x + b1(x);
        k2 = A1(x + k1*h/2)*(x + k1*h/2)  + b1(x + k1*h/2);
        k3 = A1(x + k2*h/2)*(x + k2*h/2) + b1(x + k2*h/2);
        k4 = A1(x + k3*h)*(x + k3*h) + b1(x + k3*h);

        x = x + h/6*(k1 + 2*k2 + 2*k3 + k4);
        xOff = [xOff, x];
        tOff = [tOff, (d + i*(1 - d)/nOff + initialTOn)*Ts];
        LOff = [LOff, L(x(1))];
    end
    simResult = [xOn, xOff; LOn, LOff; tOn, tOff];
    initialTOn = initialTOn + 1;
end

