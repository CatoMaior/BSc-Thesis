function cost = costFunction(point, x, par, ref, f, Np, Nc, Lparams, boostParams)

    % MPC weights
    Q = [0, 0; 0, 5];
    P = Q;
    R = 0.1;

    % boost converter variable parameters
    vIn = par(1);
    RLoad = par(2);

    % initial current
    i0 = x(1);

    % initial output voltage
    vOut0 = x(2);

    lastD = x(3);

    [~, ~, vOut, vOutPeak] = predictBoost(i0, vOut0, vIn, RLoad, f, point, Nc, Np, Lparams, boostParams);

    vAvg = (vOut(2:end) + vOutPeak)/2;

    cost = 0;
    for k = 1 : Np-1
        cost = cost + Q(2,2)*(vAvg(k) - ref)^2;
    end
    cost = cost + P(2,2)*(vAvg(Np) - ref)^2;
    
    lastDs = [lastD; point];
    for k = 1 : Nc
        cost = cost + R*(point(k) - lastDs(k))^2;
    end

end

