% plot_chronometric.m
%
% Figure 3E of:
%   Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
%   Distributed evidence accumulation across macaque large-scale neocortical
%   networks during perceptual decision making. Journal of Neuroscience.
%
% Licheng Zou, 2027

close all;

load('fig2g.mat');
% Experimental data (Roitman and Shadlen, 2002) are not included; extract them
% from the original paper and save as:
%   exp_coh.mat : variable exp_coh, coherence levels in % (column vector)
%   exp_rt.mat  : variable exp_rt, mean reaction time in ms (column vector)
load('exp_coh.mat', 'exp_coh');
load('exp_rt.mat', 'exp_rt');

contrast=[0.02:0.02:0.2,0.25,0.3,0.35,0.4,0.5,0.6,0.8];

x = contrast * 100;                % coherence (%)
y = (chr_data - 4) * 1000;         % reaction time (ms)
ft = fittype('b * exp(-k * x)', 'independent', 'x');
fitresult = fit(x(:), y(:), ft, 'StartPoint', [max(y), 0.01]);
x_fit = linspace(min(x), max(x), 200);
y_fit = fitresult.b * exp(-fitresult.k * x_fit);

figure('Position',[50,50,800,300]);hold all;
h2=scatter(exp_coh,exp_rt);
h4=plot(exp_coh,exp_rt);
h5=plot(x_fit, y_fit, 'r-', 'LineWidth', 2);

set(h2, 'MarkerEdgeColor', [0 0.5 0],'SizeData', 12, 'LineWidth', 1);
set(h5, 'Color', 'blue', 'LineWidth', 1.2);
set(h4, 'Color', [0 0.5 0],'LineStyle', '--', 'LineWidth', 1.0);

xlabel('Coherence (%)')
ylabel('Reaction time (ms)')
xlim([1,100]);xticks([1 10 50 100]);xticklabels({'10^0', '10^1', '', '10^2'});
yticks([300 600 900]);yticklabels({'300' '600' '900'});ylim([300,900])
set(gca, 'FontSize', 7); set(gca, 'LineWidth', 1);
set(gca, 'XScale', 'log');
set(gcf, 'Units', 'centimeters');
set(gcf, 'Position', [5, 5, 4.275, 5.05]);

box off;