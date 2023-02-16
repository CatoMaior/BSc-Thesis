function [i, iPeak, vOut, vOutPeak, denseX] = boost(i0, vOut0, vIn, R, d, f, precise)

    % boost converter constant parameters
    C = 20e-6;
    L = @(i) varL(i);
    vD = 0;
    RL = 0;
    Ts = 1/f;

    x0 = [i0; vOut0];

    % Matrices
    A0 = [0, 0; 0, -1/(R*C)];
    b0 = @(i) [vIn/L(i); 0];
    A1 = @(i) [0, -1/L(i); 1/C, -1/(R*C)];
    b1 = @(i) [vIn/L(i); 0];

    persistent initialTOn;
    if isempty(initialTOn)
        initialTOn = 0;
    end

    if precise
        % ON
        [tOn, xOn] = ode45(@(t, x) A0*x + b0(x(1)), [0, d*Ts], x0);
        iPeak = xOn(end, 1);
        vOutPeak = xOn(end, 2);
        % OFF
        [tOff, xOff] = ode45(@(t, x) A1(x(1))*[iPeak; vOutPeak] + b1(x(1)), [0, (1 - d)*Ts], [iPeak; vOutPeak]);
        i = xOff(end, 1);
        vOut = xOff(end, 2);
        denseX = [transpose(xOn(:, 1)), transpose(xOff(:, 1));
            transpose(xOn(:, 2)), transpose(xOff(:, 2));
            [transpose(tOn + initialTOn*Ts*ones(size(tOn))), transpose(tOff + (initialTOn + d)*Ts)]
        ];
        initialTOn = initialTOn + 1;
    else
        % ON
        Ad0 = eye(size(A0)) + A0*d*Ts + (A0*d*Ts)^2/2;
        bd0 = b0(i0)*d*Ts + A0*b0(i0)*(d*Ts)^2/2;
        xPeak = Ad0*x0 + bd0;
        iPeak = xPeak(1);
        vOutPeak = xPeak(2);
        % OFF
        Ad1 = eye(size(A1(i0))) + A1(i0)*(1-d)*Ts + (A1(i0)*(1-d)*Ts)^2/2;
        bd1 = b1(i0)*(1-d)*Ts + A1(i0)*b1(i0)*((1-d)*Ts)^2/2;
        x = Ad1*xPeak + bd1;
        i = x(1);
        vOut = x(2);
    end

end

