function violation = constraintsViolation(point, x, par, ref, refIdx, f, Np, Nc, Lparams, boostParams)

    % boost converter variable parameters
    vIn = par(1);
    RLoad = par(2);

    % maximum duty cycle
    dMax = 1;

    % minimum duty cycle
    dMin = 0;

    % maximum current
    iMax = Inf;

    % minimum current
    iMin = -Inf;

    % initial current
    i0 = x(1);

    % initial output voltage
    vOut0 = x(2);

    [i, iPeak, vOut, vOutPeak] = predictBoost(i0, vOut0, vIn, RLoad, f, point, Nc, Np, Lparams, boostParams);

    if any (point < dMin) || any(point > dMax)
        violation = Inf;
    elseif any(iPeak > iMax)
        violation = max(iPeak) - iMax;
    elseif any(i > iMax)
        violation = max(i) - iMax;
    elseif any(i < iMin)
        violation = iMin - min(i);
    else
        violation = 0;
    end

end

