function [i, iPeak, vOut, vOutPeak] = predictBoost(i0, vOut0, vIn, R, f, dutyList, Nc, Np, Lparams, boostParams)

    % number of input variables
    nu = numel(dutyList) / Nc;

    % current prediction
    i = zeros(1, Np + 1);
    i(1) = i0;

    % peak current prediction
    iPeak = zeros(1, Np);

    % output voltage prediction
    vOut = zeros(1, Np + 1);
    vOut(1) = vOut0;

    % peak output voltage prediction
    vOutPeak = zeros(1, Np);

    for k = 1 : Np
        d = dutyList(end);
        if k <= Nc
            d = dutyList(k);
        end
        [i(k+1), iPeak(k), vOut(k+1), vOutPeak(k)] = boost(i(k), vOut(k), vIn, R, d, f, Lparams, boostParams);
    end

end

