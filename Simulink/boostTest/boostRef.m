function [simResult] = boostRef(i0, vOut0, vIn, R, d, f, Lparams, boostParams)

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

    x0 = [i0; vOut0];
    
    % ON
    tOn = [0];
    xOn = [i0, vOut0];
    if d > 0
        vL = @(x) vIn - Rs*x(1);
        L = @(x) varL(x(1) - vL(x)/Rp, Lparams);
        A0 = @(x) [-Rp*(Rs + Rmos)/(L(x)*(Rp + Rs + Rmos)), 0; 0, 0];
        b0 = @(x) [Rp*vIn/(L(x)*(Rp + Rs + Rmos)); -iout/C];
        [tOn, xOn] = ode45(@(t, x) A0(x)*x + b0(x), [0, d*Ts], x0);
    end

    % OFF
    tOff = [];
    xOff = [;];
    if d < 1
        vL = @(x) vIn - x(2) - vD - Rs*x(1);
        L = @(x) varL(x(1) - vL(x)/Rp, Lparams);
        A1 = @(x) [
            -Rs*Rp/L(x), -Rp/L(x);
            Rp/C, -1/C
        ]/(Rs + Rp);
        b1 = @(x) [Rp*(vIn - vD)/L(x); (vIn - vD - iout*(Rs + Rp))/C]/(Rs + Rp);
        [tOff, xOff] = ode45(@(t, x) A1(x)*x + b1(x), [0, (1 - d)*Ts], transpose(xOn(end, :)));
    end

    simResult = transpose([
        xOn, tOn + initialTOn*Ts*ones(size(tOn));
        xOff, tOff + (initialTOn + d)*Ts
    ]);
    
    initialTOn = initialTOn + 1;
end

