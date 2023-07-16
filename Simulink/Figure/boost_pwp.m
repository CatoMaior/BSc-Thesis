set(groot, 'defaultAxesTickLabelInterpreter','latex');
set(groot, 'defaultLegendInterpreter','latex');

i = [1, 2, 1, 2, 1, 2, 1];
ti = [0, 3, 4, 7, 8, 11, 12];
t = tiledlayout(3, 1, "TileSpacing", "compact");
nexttile;
plot(ti, i, "b");
ylim([0.85, 2.1]);
xticks(ti);
xticklabels manual;
yticks([]);
grid on;

nexttile;
v = [2, 1, 2, 1, 2, 1, 2];
plot(ti, v, "b");
ylim([0.85, 2.1]);
xticks(ti);
xticklabels manual;
yticks([]);
grid on;

nexttile;
s = [1, 0, 1, 0, 1, 0, 1];
stairs(ti, s, "b");
xticks(ti);
ylim([-0.15, 1.15])
xticklabels manual;
xticklabels(["", "", "kT", "(k+d)T", "(k+1)T", "", ""]);
yticks([0, 1]);
grid on;