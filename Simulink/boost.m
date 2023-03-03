function [i, iPeak, vOut, vOutPeak] = boost(i0, vOut0, vIn, R, d, f, Lparams, boostParams)

    x = [i0; vOut0];

    Ts = 1/f;
    
    % boost converter parameters
    iout = boostParams(1);
    C = boostParams(2);
    Rmos = boostParams(3);
    vD = boostParams(4);
    Rs = boostParams(5);
    Rp = boostParams(6);

    % iout = 1; % A
    % C = 330e-6; % F
    % Rmos = 250e-3; % ohm
    % vD = 0.7; % V
    % Rs = 0.0191; % ohm
    % Rp = 450; % ohm
    L = @(i) varL(i, Lparams);

    % ON
    for i  = 0:floor(10 * d)
        A0 = [-Rp*(Rs + Rmos)/(L(x(1))*(Rp + Rs + Rmos)), 0; 0, 0];
        b0 = [Rp*vIn/(L(x(1))*(Rp + Rs + Rmos)); -iout/C];
        Ad0 = eye(size(A0)) + A0.*d*Ts + (A0.*d*Ts)^2/2;
        bd0 = b0.*d*Ts + A0*b0.*(d*Ts)^2/2;
        x = Ad0*x + bd0;
    end
    iPeak = x(1);
    vOutPeak = x(2);
    % OFF
    for i=0:10 - floor(10 * d)
        A1 = [
            -Rs*Rp/L(x(1)), -Rp/L(x(1));
            Rp/C, -1/C
        ]/(Rs + Rp);
        b1 = [Rp*(vIn - vD)/L(x(1)); (vIn - vD - iout*(Rs + Rp))/C]/(Rs + Rp);
        Ad1 = eye(size(A1)) + A1.*(1-d)*Ts + (A1.*(1-d)*Ts)^2/2;
        bd1 = b1.*(1-d)*Ts + A1*b1.*((1-d)*Ts)^2/2;
        x = Ad1*x + bd1;
    end
    i = x(1);
    vOut = x(2);

end

