function [i, iPeak, vOut, vOutPeak] = boost(i0, vOut0, vIn, R, d, f)

    x0 = [i0; vOut0];

    Ts = 1/f;

    [A0, b0, A1, b1] = matrices([vIn; R]);

    % ON
    Ad0 = eye(size(A0(i0))) + A0(i0).*d*Ts + (A0(i0).*d*Ts)^2/2;
    bd0 = b0(i0).*d*Ts + A0(i0)*b0(i0).*(d*Ts)^2/2;
    xPeak = Ad0*x0 + bd0;
    iPeak = xPeak(1);
    vOutPeak = xPeak(2);
    % OFF
    Ad1 = eye(size(A1(i0))) + A1(i0).*(1-d)*Ts + (A1(i0).*(1-d)*Ts)^2/2;
    bd1 = b1(i0).*(1-d)*Ts + A1(i0)*b1(i0).*((1-d)*Ts)^2/2;
    x = Ad1*xPeak + bd1;
    i = x(1);
    vOut = x(2);

end

