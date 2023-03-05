function [newPoint, newFrameSize] = progressiveBarrierPoll(currentPoint, pollMatrix, currentFrameSize, x, par, ref, refIdx, f, Np, Nc, tau, Lparams, boostParams)

    % number of optimization variables
    n = numel(currentPoint);

    % cost function in current point
    fOpt = costFunction(currentPoint, x, par, ref, refIdx, f, Np, Nc, Lparams, boostParams);
    viol = constraintsViolation(currentPoint, x, par, ref, refIdx, f, Np, Nc, Lparams, boostParams);

    % flag indicating if a better point is found
    success = 0;

    for i = 1 : 2*n
        testPoint = pollMatrix(:, i);

        violationTest = constraintsViolation(testPoint, x, par, ref, refIdx, f, Np, Nc, Lparams, boostParams);
        if violationTest > viol
            continue
        end
        
        fTest = costFunction(testPoint, x, par, ref, refIdx, f, Np, Nc, Lparams, boostParams);
        if violationTest < viol || (violationTest == viol && fTest < fOpt)
            currentPoint = testPoint;
            fOpt = fTest;
            viol = violationTest;
            success = 1;
%             break
        end

    end

    newFrameSize = currentFrameSize;
    for i = 1:n
        if success == 1
            newFrameSize(i) = currentFrameSize(i) + tau;
        else
            newFrameSize(i) = currentFrameSize(i) - tau;
        end
    end

    newPoint = currentPoint;
    disp([1, newPoint(1), newPoint(2), fOpt]);

end

