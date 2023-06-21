function v = pseudoRand()

    v = [0; 0];

    persistent R1;
    persistent R2;
    persistent R1shift;
    persistent R2shift;

    if isempty(R1)
        R1 = 37027;
    end
    if isempty(R2)
        R2 = 317217;
    end

    a = 27;
    m = 1048576;

    R1 = a * R1;
	R1 = mod(R1, m);
    R1shift = R1;
    v(1) = pow2(-19) * R1shift - 1;

    R2 = a * R2;
	R2 = mod(R2, m);
    R2shift = R2;
    v(2) = pow2(-19) * R2shift - 1;


end

