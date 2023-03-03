function cost = costFunction(point, x, par, ref, refIdx, f, Np, Nc, Lparams, boostParams)

    % MPC weights
    Q = [5, 0; 0, 1];
    P = Q;
    R = 0.1;

    % boost converter variable parameters
    vIn = par(1);
    RLoad = par(2);

    % initial current
    i0 = x(1);

    % initial output voltage
    vOut0 = x(2);

    [i, iPeak, vOut, vOutPeak] = predictBoost(i0, vOut0, vIn, RLoad, f, point, Nc, Np, Lparams, boostParams);

    vAvg = (vOut(2:end) + vOutPeak)/2;
    iAvg = (i(2:end) + iPeak)/2;

    dRef = 1 - vIn / ref;
    iRef = ref^2 / (vIn*RLoad);

    cost = 0;
    for k = 1 : Np-1
        cost = cost + Q(2,2)*(vAvg(k) - ref)^2;
        cost = cost + Q(1,1)*(iAvg(k) - iRef)^2;
    end
    cost = cost + P(2,2)*(vAvg(Np) - ref)^2;
    cost = cost + P(1,1)*(iAvg(Np) - iRef)^2;

    for k = 1 : Nc
        cost = cost + R*(point(k) - dRef)^2;
    end

end

