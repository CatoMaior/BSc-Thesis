function P = generatePollMatrix(frameSize, meshSize, currentPoint)

    % number of optimization variables
    n = numel(currentPoint);

    % random vector
    v = pseudoRand(size(currentPoint, 1));

    % Householder matrix
    H = eye(n) - 2 * (v * v');

    a = 1;

    % poll set
    B = zeros(n);
    for i = 1 : n
        H(H > 2^-a) = 2^-a;
        H(H < -2^-a) = -2^-a;
        B(:, i) = round(2.^(frameSize' - meshSize' + a) .* H(:, i));
    end

    % poll matrix
    P = currentPoint + 2.^meshSize'.*[B, -B];

end

