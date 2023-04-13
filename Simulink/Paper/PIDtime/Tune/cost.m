function cost = cost(x)
    boost_init;
    persistent id;
    if isempty(id)
        id = 0;
    end
    newFile = "c" + id;
    id = id + 1;
    Kp = x(1);
    Ki = x(2);
    copyfile("PIDtime_boost_R2023a.slx", newFile + ".slx", "f");
    while ~isfile(newFile + ".slx")
        disp("waiting");
    end
    load_system(newFile);
    set_param(newFile + "/Subsystem/Kp", 'Gain', num2str(Kp));
    set_param(newFile + "/Subsystem/Ki", 'Gain', num2str(Ki));
    simResult = sim(newFile);
    % save_system(newFile);
    % close_system(newFile);
    delete(newFile + ".slx");
    if isfile(newFile + ".slx.autosave")
        delete(newFile + ".slx.autosave");
    end
    if isfile(newFile + ".slxc")
        delete(newFile + ".slxc");
    end
    vRef = @(t) ref + (t > tStep)*(ref2 - ref);
    result = [simResult.vout, simResult.tout];
    newResult = [];
    for i = 1:size(result)
        if result(i, 2) < 5e-3 || (result(i, 2) > tStep && result(i, 2) < 1e-2)
            newResult(end + 1, :) = result(i, :);
        end
    end
    refArray = arrayfun(vRef, newResult(:, 2));
    cost = immse(refArray, newResult(:, 1));
end

