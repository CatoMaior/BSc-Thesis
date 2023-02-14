function [i, iPeak, vOut, vOutPeak, denseX] = boost(i0, vOut0, vIn, R, d, f, precise, nSamples)

    % boost converter constant parameters
    C = 20e-6;
    L = varL(i0);
    vD = 0;
    RL = 0;
    Ts = 1/f;

    x0 = [i0; vOut0];

    % Matrices
    A0 = [0, 0; 0, -1/(R*C)];
    b0 = [vIn/L; 0];
    A1 = [0, -1/L; 1/C, -1/(R*C)];
    b1 = [vIn/L; 0];
    
    persistent initialT;
    if isempty(initialT)
        initialT = 0;
    end

    if precise
        % ON
        xPeak = expm(A0*d*Ts)*x0 + integral(@(t) expm(A0*t)*b0, 0, d*Ts, 'ArrayValued', true);
        iPeak = xPeak(1);
        vOutPeak = xPeak(2);
        % OFF
        x = expm(A1*(1-d)*Ts)*xPeak + integral(@(t) expm(A1*t)*b1, 0, (1-d)*Ts, 'ArrayValued', true);
        i = x(1);
        vOut = x(2);
        % dense values calculation
        denseX = zeros(3, nSamples);
        for j=1:nSamples - 2
            if j/nSamples < d
                denseX(1:2, j) = expm(A0*j/nSamples*Ts)*x0 + integral(@(t) expm(A0*t)*b0, 0, j/nSamples*Ts, 'ArrayValued', true);
                % denseX(:, j) = [0; 0];
            else
                denseX(1:2, j) = expm(A1*Ts*(j/nSamples - d))*xPeak + integral(@(t) expm(A1*t)*b1, 0, Ts*(j/nSamples - d), 'ArrayValued', true);
                % denseX(:, j) = [0; 0];
            end
            denseX(3, j) = (j/nSamples + initialT)*Ts;
        end
        denseX(:, end - 1) = [iPeak; vOutPeak; (d + initialT)*Ts];
        denseX(:, end) = [i; vOut; (initialT + 1)*Ts];
        denseX = transpose(sortrows(transpose(denseX), 3));
        initialT = initialT + 1;
    else
        % ON
        Ad0 = eye(size(A0)) + A0*d*Ts + (A0*d*Ts)^2/2;
        bd0 = b0*d*Ts + A0*b0*(d*Ts)^2/2;
        xPeak = Ad0*x0 + bd0;
        iPeak = xPeak(1);
        vOutPeak = xPeak(2);
        % OFF
        Ad1 = eye(size(A1)) + A1*(1-d)*Ts + (A1*(1-d)*Ts)^2/2;
        bd1 = b1*(1-d)*Ts + A1*b1*((1-d)*Ts)^2/2;
        x = Ad1*xPeak + bd1;
        i = x(1);
        vOut = x(2);
    end


end

