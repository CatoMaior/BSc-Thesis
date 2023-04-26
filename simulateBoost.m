function [simResult] = simulateBoost(x0, param, d, Ts)

    [A0, b0, A1, b1] = matrices(param);

    persistent initialTOn;
    if isempty(initialTOn)
        initialTOn = 0;
    end
    
    % ON
    [tOn, xOn] = ode45(@(t, x) A0(x(1))*x + b0(x(1)), [0, d*Ts], x0);
    % OFF
    [tOff, xOff] = ode45(@(t, x) A1(x(1))*x + b1(x(1)), [0, (1 - d)*Ts], transpose(xOn(end, :)));

    simResult = transpose([
        xOn, tOn + initialTOn*Ts*ones(size(tOn));
        xOff, tOff + (initialTOn + d)*Ts
    ]);
    
    initialTOn = initialTOn + 1;
end

