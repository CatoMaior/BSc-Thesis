% Run Simulink simulation before running this script

close all;

% cd ../;
% out = sim("boost_R2021b.slx");
% cd ./Figure;

plots = [2, 1, 3, 4];

limits = [
    -0.5, 8;
    0, 3;
    0.1, 0.9;
    1e-5, 3.3e-5;
];

ys = [
    0, 4, 8;
    0, 1.5, 3;
    0.2, 0.5, 0.8;
    1e-5, 2e-5, 3e-5;
];

ylabels = [
    "$v$ [V]";
    "$i_{L}$ [A]";
    "$u$";
    "$L$ [$\mu$H]";
];

letters = ["(a)", "(b)", "(c)", "(d)"];
y = [0.31, 0.33, 0.41, 0.32];
t = tiledlayout(4, 1, "TileSpacing", "tight");
for i=1:4
    nexttile;
    if i == 1
        yline(2.53, '--', 'LineWidth', 1.5, 'Color', 'black', 'Alpha', 0.3);
        hold;
    end
    if i == 2
        stairs([0, 7e-3, 15e-3], [5, 7, 7], '--', 'LineWidth', 1.5, 'Color', 'black');
        hold;
    end
    if i == 3
        yline(0.2, '--', 'LineWidth', 1.5, 'Color', 'black', 'Alpha', 0.3);
        hold;
        yline(0.8, '--', 'LineWidth', 1.5, 'Color', 'black', 'Alpha', 0.3);
    end
    plot(out.tout, out.ScopeData1.signals(plots(i)).values, ...
        'LineWidth', 2, ...
        'Color', 'blue' ...
    );    
    xticklabels([]);
    ylim(limits(plots(i), :));
    yticks(ys(plots(i), :));
    ylabel(ylabels(plots(i)), "Interpreter", "latex");
    box on;
    grid on;
    text(0.975, y(i), letters(i), 'Units', 'Normalized', 'VerticalAlignment', 'Top', 'FontSize', 6);
end

xticklabels([0 5 10 15]);
yticklabels([10 20 30]);

xlabel("t [ms]", "Interpreter", "latex");

fontsize(t,scale=3);

