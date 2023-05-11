function [point, currCost] = MPC(x, par, ref, f, Np, Nc, Lparams, boostParams)

    iMax = 2.5;

    point0 = 0.5*ones(Nc, 1);
    A = [];
    b = [];
    Aeq = [];
    beq = [];
    lb = 0.2*ones(Nc, 1);
    ub = 0.8*ones(Nc, 1);

    function [c, ceq] = mycon(point)

        vin = par(1);
        Rmos = boostParams(3);
        vD = boostParams(4);
        Rs = boostParams(5);
        Rp = boostParams(6);

        ceq = [];
        [iL, iLPeak, vout, voutPeak] = predictBoost(x(1), x(2), par(1), 0, f, point, ...
            Nc, Np, Lparams, boostParams);
        i = (Rp*iL + vin + vD - vout)/(Rp + Rs);
        iPeak = (Rp*iLPeak + vin)/(Rp + Rs + Rmos);
        c = [
                i(2:end) - iMax*ones(size(i(2:end)))
                iPeak - iMax*ones(size(iPeak));
            ];
    end

    nonlcon = @(point) mycon(point);
    % options = optimoptions('fmincon', 'Algorithm', 'sqp', 'UseParallel', true);
    options = optimoptions('fmincon', 'Algorithm', 'sqp');
    point = fmincon(@(point) costFunction(point, x, par, ref, f, Np, Nc, Lparams, boostParams), ...
        point0, A, b, Aeq, beq, lb, ub, nonlcon, options);
    currCost = costFunction(point, x, par, ref, f, Np, Nc, Lparams, boostParams);

end

