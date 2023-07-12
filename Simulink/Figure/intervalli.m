close all;
clear;
n_s = 8;
u = 0.78;
n_on = floor(n_s*u);
n_off = n_s - n_on;
h_on = u/n_on;
h_off = (1-u)/n_off;

t = 0;
for i = 1:n_on
    t = [t, i*h_on]; %#ok<*AGROW>
end
for i = 1:n_off
    t = [t, u+i*h_off];
end

offset = 1;

i = 0;
for j = 1:n_on
    i = [i, offset + j^2];
end
for j = 1:n_off
    i = [i, offset + 0.5*(j - n_s)^2];
end

f = figure;
plot(t, i, '-o', "MarkerFaceColor", "blue", "LineWidth", 2);
xlim([-0.065, 1.065]);
ylim([-35, 45]);
xticks(t);
yticks([i(1), i(n_s + 1), i(n_on + 1)]);
xlabels = strings(size(t));
xlabels([1, n_on + 1, n_s + 1]) = [
    "$$(k + j)T$$"
    "$$(k + j + u_{k+j|k})T$$"
    "$$(k + j + 1)T$$"
];
xticklabels(xlabels);
xtickangle(30);
ylabels = [
    "$$i_{0, k + j|k}$$"
    "$$i_{n_{s} - 1, k + j|k}$$"
    "$$i_{n_{on, k+j|k} - 1, k + j|k}$$"
];
yticklabels(ylabels);
ytickangle(0);
box("off");
grid("on");
ax = gca;
ax.GridLineStyle = "-";
ax.GridAlpha = 0.10;
ax.GridLineWidth = 0.5;
xline(t(1), "Color", [0.15, 0.15, 0.15], "Alpha", 0.20);
xline(t(n_on + 1), "Color", [0.15, 0.15, 0.15], "Alpha", 0.20);
xline(t(end), "Color", [0.15, 0.15, 0.15], "Alpha", 0.20);

yline(i(1), "Color", [0.15, 0.15, 0.15], "Alpha", 0.20);
yline(i(n_on + 1), "Color", [0.15, 0.15, 0.15], "Alpha", 0.20);
yline(i(end), "Color", [0.15, 0.15, 0.15], "Alpha", 0.20);

txt_offs = 5;
yl = ylim;

set(groot, 'defaultAxesTickLabelInterpreter','latex');
set(groot, 'defaultLegendInterpreter','latex');

I_kj = annotation('doublearrow');
I_kj.Parent = ax;
I_kj.Position = [0, 2*yl(1)/3, 1, 0];
label_Ikj = annotation('textbox');
label_Ikj.Interpreter = "latex";
label_Ikj.Parent = ax;
label_Ikj.Position = [0.5, 2*yl(1)/3 + txt_offs, 0, 0];
label_Ikj.HorizontalAlignment = "center";
label_Ikj.VerticalAlignment = "middle";
label_Ikj.String = "$$I_{k+j|k}$$";

I_onkj = annotation('doublearrow');
I_onkj.Parent = ax;
I_onkj.Position = [0, yl(1)/3, t(n_on), 0];
label_Ionkj = annotation('textbox');
label_Ionkj.Interpreter = "latex";
label_Ionkj.Parent = ax;
label_Ionkj.Position = [t(n_on)/2, yl(1)/3 + txt_offs, 0, 0];
label_Ionkj.HorizontalAlignment = "center";
label_Ionkj.VerticalAlignment = "middle";
label_Ionkj.String = "$$I_{on,k+j|k}$$";

I_offkj = annotation('doublearrow');
I_offkj.Parent = ax;
I_offkj.Position = [t(n_on), yl(1)/3, t(end) - t(n_on), 0];
label_Ioffkj = annotation('textbox');
label_Ioffkj.Interpreter = "latex";
label_Ioffkj.Parent = ax;
label_Ioffkj.Position = [t(n_on) + (t(end) - t(n_on))/2, yl(1)/3 + txt_offs, 0, 0];
label_Ioffkj.HorizontalAlignment = "center";
label_Ioffkj.VerticalAlignment = "middle";
label_Ioffkj.String = "$$I_{off,k+j|k}$$";

h_onkj = annotation('doublearrow');
h_onkj.Parent = ax;
h_onkj.Position = [t(n_on), 0, h_on, 0];
label_honkj = annotation('textbox');
label_honkj.Interpreter = "latex";
label_honkj.Parent = ax;
label_honkj.Position = [t(n_on) + h_on/2, txt_offs, 0, 0];
label_honkj.HorizontalAlignment = "center";
label_honkj.VerticalAlignment = "middle";
label_honkj.String = "$$h_{on,k+j|k}$$";

h_offkj = annotation('doublearrow');
h_offkj.Parent = ax;
h_offkj.Position = [t(n_on + 1), 0, h_off, 0];
label_hoffkj = annotation('textbox');
label_hoffkj.Interpreter = "latex";
label_hoffkj.Parent = ax;
label_hoffkj.Position = [t(n_on + 1) + h_off/2, txt_offs, 0, 0];
label_hoffkj.HorizontalAlignment = "center";
label_hoffkj.VerticalAlignment = "middle";
label_hoffkj.String = "$$h_{off,k+j|k}$$";

fontsize(gca,scale=3)

%exportgraphics(f, "untitled.pdf")