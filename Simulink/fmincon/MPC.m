function [point, currCost, flag] = MPC(x, par, ref, f, Np, Nc, Lparams, boostParams)

    iMax = 4;

    point0 = 0.5*ones(Nc + 1, 1);
    A = [];
    b = [];
    Aeq = [1, zeros(1, Nc)];
    beq = x(3);
    lb = zeros(Nc + 1, 1);
    ub = ones(Nc + 1, 1);

    function [c, ceq] = mycon(point)
        ceq = [];
        [i, ~, ~, ~] = predictBoost(x(1), x(2), par(1), 0, f, point, ...
            Nc, Np, Lparams, boostParams);
        c = i(2:end) - iMax*ones(size(i(2:end)));
    end

    nonlcon = @(point) mycon(point);
    options = optimoptions('fmincon','Algorithm','sqp');
    [point, ~, flag] = fmincon(@(point) costFunction(point, x, par, ref, f, Np, Nc, Lparams, boostParams), ...
        point0, A, b, Aeq, beq, lb, ub, nonlcon, options);
    currCost = costFunction(point, x, par, ref, f, Np, Nc, Lparams, boostParams);

end

