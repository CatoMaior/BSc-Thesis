function inductance = varL(i, Lparams)
    Lnom = Lparams(1);
    % Lsat = Lparams(2);
    % sigmaL = Lparams(3);
    % IL = Lparams(4);
    % 
    % x1 = Lsat/Lnom;
    % x2 = sigmaL;
    % x3 = IL;
    % alpha = x2*(abs(i) - x3);
    % gamma = x1 + (1-x1)/2*(1-2/pi*atan(alpha));
    % inductance = Lnom*gamma*1e-6;
    inductance = Lnom*1e-6;
end

