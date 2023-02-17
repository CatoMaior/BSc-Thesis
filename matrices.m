function [A0, b0, A1, b1] = matrices(vIn, R)
    % boost converter constants
    C = 20e-6;
    L = @(i) varL(i);
    vD = 0;
    RL = 0;

    A0 = [0, 0; 0, -1/(R*C)];
    b0 = @(i) [vIn/L(i); 0];
    A1 = @(i) [0, -1/L(i); 1/C, -1/(R*C)];
    b1 = @(i) [vIn/L(i); 0];
end

