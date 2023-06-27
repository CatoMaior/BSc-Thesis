function [i, iPeak, vOut, vOutPeak] = boost(i0, vOut0, vIn, ~, d, f, Lparams, boostParams)

    x = [i0; vOut0];

    Ts = 1/f;
    
    % boost converter parameters
    iout = boostParams(1);
    C = boostParams(2);
    Rmos = boostParams(3);
    vD = boostParams(4);
    Rs = boostParams(5);
    Rp = boostParams(6);
    nPoints = boostParams(7);

    % ON
    nOn = floor(nPoints*d);
    for i  = 1:nOn
        L = @(i) varL(i, Lparams);
        F1 = [
            Rp * (vIn - (Rs + Rmos) * x(1)) / (L(x(1)) * (Rs + Rp + Rmos));
            -iout / C
        ];
        x = x + F1.*d*Ts/nOn;
    end
    iPeak = x(1);
    vOutPeak = x(2);
    % OFF
    nOff = nPoints - nOn;
    for i=1:nOff
        L = @(i) varL(i, Lparams);
        F0 = [
            Rp * (vIn - vD - Rs * x(1) - x(2)) / (L(x(1)) * (Rs + Rp));
            (Rp * x(1) - x(2) + vIn - vD - (Rs + Rp) * iout) / (C * (Rs + Rp))
        ];
        x = x + F0.*(1-d)*Ts/nOff;
    end
    i = x(1);
    vOut = x(2);
end


