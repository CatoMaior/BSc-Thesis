function [i, iPeak, vOut, vOutPeak] = boost(i0, vOut0, vIn, R, d, f, Lparams, boostParams)

    x0 = [i0; vOut0];

    Ts = 1/f;
    
    % boost converter parameters
    iout = boostParams(1);
    C = boostParams(2);
    Rmos = boostParams(3);
    vD = boostParams(4);
    Rs = boostParams(5);
    Rp = boostParams(6);
    
    L = Lparams(1)*1e-6;

    iPeak = i0;
    vOutPeak = vOut0;
    if d > 0
        A0 = [-Rp*(Rs + Rmos)/L*(Rp + Rs + Rmos), 0; 0, 0];
        b0 = [Rp*vIn/(L*(Rp + Rs + Rmos)); -iout/C];
        [~, x] = ode45(@(t, x) A0*x + b0, [0, d*Ts], x0);
        iPeak = x(end, 1);
        vOutPeak = x(end, 2);
    end
    i = iPeak;
    vOut = vOutPeak;
    if d < 1
        A1 = [
            -Rs*Rp/L, -Rp/L;
            Rp/C, -1/C
        ]/(Rs + Rp);
        b1 = [Rp*(vIn - vD)/L; (vIn - vD - iout*(Rs + Rp))/C]/(Rs + Rp);
        [~, x] = ode45(@(t, x) A1*x + b1, [0, (1 - d)*Ts], [iPeak; vOutPeak]);
        i = x(end, 1);
        vOut = x(end, 2);
    end
end


