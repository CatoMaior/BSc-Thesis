function startingPoint = shiftOpt(opt, nu)

    startingPoint = [opt(nu+1 : end); opt(end-nu+1 : end)];

end

