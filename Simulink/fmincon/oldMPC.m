function [opt, currCost] = MPC(x, par, ref, f, Np, Nc, Lparams, boostParams)

    iMax = 4;

    % cost = @(ivd) costFunction(ivd(3, :), ivd(:, 1), par, ref, f, Np, Nc, Lparams, boostParams);
    % TODO rimpire, doc https://it.mathworks.com/help/optim/ug/fmincon.html
    x0 = repmat(x, 1, Np);
    Aeq = [eye(3), zeros(3, 2*Np)];
    % Aeq = zeros(3, 3*Np);
    % Aeq(1, 1) = 1;
    % Aeq(2, 4) = 1;
    % Aeq(3, 7) = 1;
    % % Aeq([1, 1], [2, 4], [3, 7]) = 1;
    beq = x;
    A = [];
    b = [];
    lb = repmat([-Inf; -Inf; 0], 1, Np);
    ub = repmat([iMax; Inf; 1], 1, Np);

    function [c, ceq] = mycon(ivd)
        c = [];
        [i, ~, vOut, ~] = predictBoost(ivd(1, 1), ivd(2, 1), par(1), 0, f, ivd(3, 1:(Np - 1)), Nc, Np, Lparams, boostParams);
        predicted = [i; vOut];
        ceq = [
            ivd(1:2, :) - predicted
        ];
    end

    nonlcon = @(ivd) mycon(ivd);
    % options = optimoptions('fmincon','Algorithm','sqp', 'UseParallel', true);
    options = optimoptions('fmincon','Algorithm','sqp');
    [ivd, ~, exitflag] = fmincon(@(ivd) costFunction(ivd(3, :), ivd(:, 1), par, ref, f, Np, Nc, Lparams, boostParams), x0, A, b, Aeq, beq, lb, ub, nonlcon, options);
    % disp(exitflag);
    opt = ivd(3, :);
    currCost = costFunction(ivd(3, :), ivd(:, 1), par, ref, f, Np, Nc, Lparams, boostParams);

end

