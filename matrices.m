function [A0, b0, A1, b1] = matrices(param)
    
    vIn = param(1);
    R = param(2);
    
    % boost converter parameters
    C = 20e-6;
    L = @(i) varL(i);
    vD = 0;
    RL = 0;

    A0 = @(i) [-RL/L(i), 0; 0, -1/(R*C)];
    b0 = @(i) [vIn/L(i); 0];
    A1 = @(i) [-RL/L(i), -1/L(i); 1/C, -1/(R*C)];
    b1 = @(i) [(vIn - vD)/L(i); 0];

end

