close all;
clear;
set(groot, 'defaultAxesTickLabelInterpreter','latex');
set(groot, 'defaultLegendInterpreter','latex');

f = figure;
plot([]);
hold;

grid on;

ax = gca;
ax.GridColor = "black";
ax.GridAlpha = 0.6;
box on;

xticks([1, 2, 3, 4, 5, 6, 7]);
yticks([1, 2, 3, 4, 5, 6, 7]);

xticklabels([]);
yticklabels([]);

xlim([1, 7]);
ylim([1, 7]);

frm = rectangle('EdgeColor', [1, 0, 0, 1], 'LineWidth', 3);
frm.Parent = ax;
frm.Position = [2, 2, 4, 4];
plot(3, 3, "Marker", "o", "MarkerSize", 15, "MarkerFaceColor", "black", "MarkerEdgeColor", "black");
plot(5, 5, "Marker", "o", "MarkerSize", 15, "MarkerFaceColor", "black", "MarkerEdgeColor", "black");
plot(2, 5, "Marker", "o", "MarkerSize", 15, "MarkerFaceColor", "black", "MarkerEdgeColor", "black");
plot(6, 3, "Marker", "o", "MarkerSize", 15, "MarkerFaceColor", "black", "MarkerEdgeColor", "black");

als = 0.95;
all = 0.97;

d_m1 = annotation('arrow', 'Color', 'blue', "LineWidth", 2);
d_m1.Parent = ax;
d_m1.Position = [4, 4, -1 * als, -1* als];
label_dm1 = annotation('textbox', 'Color', 'blue');
label_dm1.Interpreter = "latex";
label_dm1.Parent = ax;
label_dm1.String = '$$d_{i,-1}$$';
label_dm1.Position = [3.5, 3.5, 0, 0];

d1 = annotation('arrow', 'Color', 'blue', "LineWidth", 2);
d1.Parent = ax;
d1.Position = [4, 4, 1 * als, 1 * als];
label_d1 = annotation('textbox', 'Color', 'blue');
label_d1.Interpreter = "latex";
label_d1.Parent = ax;
label_d1.String = '$$d_{i,1}$$';
label_d1.Position = [4.5, 4.5, 0, 0];

d_m2 = annotation('arrow', 'Color', 'blue', "LineWidth", 2);
d_m2.Parent = ax;
d_m2.Position = [4, 4, -2 * all, 1 * all];
label_dm2 = annotation('textbox', 'Color', 'blue');
label_dm2.Interpreter = "latex";
label_dm2.Parent = ax;
label_dm2.String = '$$d_{i,-2}$$';
label_dm2.Position = [3, 4.5, 0, 0];
label_dm2.HorizontalAlignment = "right";

d_2 = annotation('arrow', 'Color', 'blue', "LineWidth", 2);
d_2.Parent = ax;
d_2.Position = [4, 4, 2 * all, -1 * all];
label_d2 = annotation('textbox', 'Color', 'blue');
label_d2.Interpreter = "latex";
label_d2.Parent = ax;
label_d2.String = '$$d_{i,2}$$';
label_d2.Position = [4.5, 3.5, 0, 0];

u_ki = annotation('textbox');
u_ki.Interpreter = "latex";
u_ki.Parent = ax;
u_ki.String = '$$z_{i}$$';
u_ki.Position = [4, 4.15, 0, 0];
u_ki.HorizontalAlignment = "right";
u_ki.VerticalAlignment = "bottom";

hoffs = 0.7;
voffs = 0.6;

deltai1 = annotation('doublearrow', x_to_norm_v2(2,3),[0.07, 0.07]);
label_deltai1 = annotation('textbox');
label_deltai1.Interpreter = "latex";
label_deltai1.Parent = ax;
label_deltai1.String = '$$2^{\delta_{i}^{(1)}}$$';
label_deltai1.Position = [2.5, voffs, 0, 0];
label_deltai1.HorizontalAlignment = "center";
label_deltai1.VerticalAlignment = "top";

deltai2 = annotation('doublearrow', [0.09, 0.09], y_to_norm_v2(2,3));
label_deltai2 = annotation('textbox');
label_deltai2.Interpreter = "latex";
label_deltai2.Parent = ax;
label_deltai2.String = '$$2^{\delta_{i}^{(2)}}$$';
label_deltai2.Position = [hoffs, 2.5, 0, 0];
label_deltai2.HorizontalAlignment = "right";
label_deltai2.VerticalAlignment = "middle";

Deltai1 = annotation('doublearrow', x_to_norm_v2(4,6),[0.07, 0.07]);
label_Deltai1 = annotation('textbox');
label_Deltai1.Interpreter = "latex";
label_Deltai1.Parent = ax;
label_Deltai1.String = '$$2^{\Delta_{i}^{(1)}}$$';
label_Deltai1.Position = [5, voffs, 0, 0];
label_Deltai1.HorizontalAlignment = "center";
label_Deltai1.VerticalAlignment = "top";

Deltai2 = annotation('doublearrow', [0.09, 0.09], y_to_norm_v2(4,6));
label_Deltai2 = annotation('textbox');
label_Deltai2.Interpreter = "latex";
label_Deltai2.Parent = ax;
label_Deltai2.String = '$$2^{\Delta_{i}^{(1)}}$$';
label_Deltai2.Position = [hoffs, 5, 0, 0];
label_Deltai2.HorizontalAlignment = "right";
label_Deltai2.VerticalAlignment = "middle";

plot(4, 4, "Marker", "square", "MarkerSize", 18, "MarkerFaceColor", "black", "MarkerEdgeColor", "black");

fontsize(gca,scale=3);




