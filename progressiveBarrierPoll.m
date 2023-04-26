function [newPoint, newFrameSize] = progressiveBarrierPoll(currentPoint, pollMatrix, currentFrameSize, x, par, ref, refIdx, f, Np, Nc, tau)

    % number of optimization variables
    n = numel(currentPoint);

    % cost function in current point
    fOpt = costFunction(currentPoint, x, par, ref, refIdx, f, Np, Nc);
    viol = constraintsViolation(currentPoint, x, par, ref, refIdx, f, Np, Nc);

    % flag indicating if a better point is found
    success = 0;

    for i = 1 : 2*n
        testPoint = pollMatrix(:, i);

        violationTest = constraintsViolation(testPoint, x, par, ref, refIdx, f, Np, Nc);
        if violationTest > viol
            continue
        end
        
        fTest = costFunction(testPoint, x, par, ref, refIdx, f, Np, Nc);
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

end

