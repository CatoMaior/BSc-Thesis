function inductance = varL(i)
    shift = 1;
    compression = 1;
    amplitude = 100e-6;
    inductance = amplitude*(atan(-i/compression + shift*pi) + pi/2)/pi;
end

