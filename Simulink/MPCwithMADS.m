function [opt, frameSize, currCost] = MPCwithMADS(startingPoint, x, par, ref, refIdx, f, Np, Nc, delta0, tau, K, Lparams, boostParams)

    % frame size update
    frameSize = delta0;
    meshSize = delta0;

    % current point
    currentPoint = startingPoint;

    for i = 1 : K

        if frameSize < -12
            break;
        end

        for j = 1:numel(frameSize)
            if frameSize(j) < 0
                meshSize(j) = frameSize(j) + frameSize(j);
            else
                meshSize(j) = frameSize(j);
            end
        end
        
        P = generatePollMatrix(frameSize, meshSize, currentPoint);

        % polling
        [currentPoint, frameSize] = progressiveBarrierPoll(currentPoint, P, frameSize, x, par, ref, refIdx, f, Np, Nc, tau, Lparams, boostParams);
        
    end

    currCost = costFunction(currentPoint, x, par, ref, refIdx, f, Np, Nc, Lparams, boostParams);

    disp([0, currentPoint(1), currentPoint(2), currCost]);
    disp("########################");

    opt = currentPoint;

end

