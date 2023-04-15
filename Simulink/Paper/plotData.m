run("constLMPC/boost_init.m");
load("constLMPC/constLMPC_log.mat");
load("varLMPC/varLMPC_log.mat");
load("fastPI/fastPI_log.mat");
load("slowPI/slowPI_log.mat");
ylabels = ["v_{out} [V]", "i_L [A]", "d", "L [H]"];
locations = ["southeast", "northeast", "northeast", "southeast"];
figure;
for i = 1:4
    subplot(2, 2, i);
    hold on;
    plot(constLMPC_log.tout, constLMPC_log.constLMPC_log.signals(i).values);
    plot(fastPI_log.tout, fastPI_log.fastPI_log.signals(i).values);
    plot(varLMPC_log.tout, varLMPC_log.varLMPC_log.signals(i).values);
    set(gca,'XLim',[0, constLMPC_log.tout(end)])
    xlabel("t [s]");
    ylabel(ylabels(i));
    if i == 1
        fplot(@(t) ref + (t > tStep)*(ref2 - ref), [0, ts], "--");
    end
end
hold off;
lgnd = legend('show');
lgnd.Position = [0.4380, 0.9547, 0.1604, 0.0222];
legend({"constLMPC", "fastPI", "varLMPC"}, 'Orientation', 'horizontal');
run("slowPI/boost_init.m");
figure;
for i = 1:4
    subplot(2, 2, i);
    hold on;
    plot(slowPI_log.tout, slowPI_log.slowPI_log.signals(i).values);
    xlabel("t [s]");
    ylabel(ylabels(i));
    if i == 1
        fplot(@(t) ref + (t > tStep)*(ref2 - ref), [0, ts], "--");
    end
    set(gca,'XLim',[0, slowPI_log.tout(end)])
end