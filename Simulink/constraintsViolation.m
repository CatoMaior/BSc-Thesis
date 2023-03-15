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

    violation = sum((i(i>iMax)-iMax).^2)+sum((iPeak(iPeak>iMax)-iMax).^2);
    violation = violation + sum(iMin-(i(i<iMin)).^2) + sum(iMin-(iPeak(iPeak<iMin)).^2);
    if any (point < dMin) || any(point > dMax)
        violation = Inf;
    end

end

