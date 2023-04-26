function [i, iPeak, vOut, vOutPeak] = boost(i0, vOut0, vIn, R, d, f, Lparams, boostParams)

    x0 = [i0; vOut0];

    Ts = 1/f;
    
    % boost converter parameters
    iout = boostParams(1);
    C = boostParams(2);
    Rmos = boostParams(3);
    vD = boostParams(4);
    Rs = boostParams(5);
    Rp = boostParams(6);
    % nPoints = boostParams(7);

    iPeak = i0;
    vOutPeak = vOut0;
    if d > 0
        vL = @(i) vIn - Rs*i;
        L = @(i) varL(i - vL(i)/Rp, Lparams);
        A0 = @(x) [-Rp*(Rs + Rmos)/(L(x(1))*(Rp + Rs + Rmos)), 0; 0, 0];
        b0 = @(x) [Rp*vIn/(L(x(1))*(Rp + Rs + Rmos)); -iout/C];
        [~, x] = ode45(@(t, x) A0(x)*x + b0(x), [0, d*Ts], x0);
        iPeak = x(end, 1);
        vOutPeak = x(end, 2);
    end
    i = iPeak;
    vOut = vOutPeak;
    if d < 1
        vL = @(x) vIn - x(2) - vD - Rs*x(1);
        L = @(x) varL(x(1) - vL(x)/Rp, Lparams);
        A1 = @(x) [
            -Rs*Rp/L(x), -Rp/L(x);
            Rp/C, -1/C
        ]/(Rs + Rp);
        b1 = @(x) [Rp*(vIn - vD)/L(x); (vIn - vD - iout*(Rs + Rp))/C]/(Rs + Rp);
        [~, x] = ode45(@(t, x) A1(x)*x + b1(x), [0, (1 - d)*Ts], [iPeak; vOutPeak]);
        i = x(end, 1);
        vOut = x(end, 2);
    end
    
    % % ON
    % nOn = floor(nPoints*d);
    % for i  = 1:nOn
    %     vL = vIn - Rs*x(1);
    %     L = @(i) varL(i - vL/Rp, Lparams);
    %     A0 = [-Rp*(Rs + Rmos)/(L(x(1))*(Rp + Rs + Rmos)), 0; 0, 0];
    %     b0 = [Rp*vIn/(L(x(1))*(Rp + Rs + Rmos)); -iout/C];
    %     Ad0 = eye(size(A0)) + A0.*d*Ts/nOn;
    %     bd0 = b0.*d*Ts/nOn;
    %     x = Ad0*x + bd0;
    % end
    % iPeak = x(1);
    % vOutPeak = x(2);
    % % OFF
    % nOff = nPoints - nOn;
    % for i=1:nOff
    %     vL = vIn - x(2) - vD - Rs*x(1);
    %     L = @(i) varL(i - vL/Rp, Lparams);
    %     A1 = [
    %         -Rs*Rp/L(x(1)), -Rp/L(x(1));
    %         Rp/C, -1/C
    %     ]/(Rs + Rp);
    %     b1 = [Rp*(vIn - vD)/L(x(1)); (vIn - vD - iout*(Rs + Rp))/C]/(Rs + Rp);
    %     Ad1 = eye(size(A1)) + A1.*(1-d)*Ts/nOff;
    %     bd1 = b1.*(1-d)*Ts/nOff;
    %     x = Ad1*x + bd1;
    % end
    % i = x(1);
    % vOut = x(2);
end


