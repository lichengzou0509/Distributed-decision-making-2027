% plot_correlation.m
%
% Figure 7F of:
%   Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
%   Distributed evidence accumulation across macaque large-scale neocortical
%   networks during perceptual decision making. Journal of Neuroscience.
%
% Run mainsim.m first to generate fig6.mat.
%
% Licheng Zou, 2027

clear all;close all;

load('subgraphData40.mat');
load('parietal.mat');
load('fig6.mat');

to_affect=[6 9 13 14 16 17 19:22 24:40];

to_lesion=[8,to_affect];

selected_mean=all_together_mean(to_lesion,to_affect);

avg_matrix=selected_mean';

sln_select=sln(to_affect, to_lesion);
fln_select=fln(to_affect, to_lesion);

par=parameters(Areas,fln,sln,hierVals,0.40,nmda,gaba,myfit_parietal);
bringparam(par)

sc_select=We(to_affect, to_lesion);

sc_select_flat = sc_select(:);
sln_select_flat = sln_select(:);
fln_select_flat = fln_select(:);
avg_matrix_flat = avg_matrix(:);

% Calculate correlation coefficients and p-values
[cor_fln, p_fln] = corr(avg_matrix_flat, fln_select_flat);
[cor_sln, p_sln] = corr(avg_matrix_flat, sln_select_flat);
[cor_sc, p_sc] = corr(avg_matrix_flat, sc_select_flat);

figure;

% Scatter plot for avg_matrix vs. fln_select
subplot(3, 1, 1);
scatter(avg_matrix_flat, fln_select_flat, 8, [0 0 0.7], 'filled', 'MarkerFaceAlpha', 0.8); % Dark blue
hold on;
lsline; % Add regression line
xlabel('Ramping speed change');
ylabel('FLN');
grid off;
title(sprintf('r = %.2f, p = %.2g', cor_fln, p_fln), 'FontWeight', 'normal');
set(gca,'FontSize',7,'LineWidth',1,'TickLength',[0.01 0.01],'box','off')

% Scatter plot for avg_matrix vs. sln_select
subplot(3, 1, 2);
scatter(avg_matrix_flat, sln_select_flat, 8, [0.7 0 0], 'filled', 'MarkerFaceAlpha', 0.8); % Dark red
hold on;
lsline; % Add regression line
xlabel('Ramping speed change');
ylabel('SLN');
grid off;
title(sprintf('r = %.2f, p = %.2g', cor_sln, p_sln), 'FontWeight', 'normal');
set(gca,'FontSize',7,'LineWidth',1,'TickLength',[0.01 0.01],'box','off')

% Scatter plot for avg_matrix vs. sc_select
subplot(3, 1, 3);
scatter(avg_matrix_flat, sc_select_flat, 8, [0 0.5 0], 'filled', 'MarkerFaceAlpha', 0.8); % Dark green
hold on;
lsline; % Add regression line
xlabel('Ramping speed change');
ylabel('FLN \circ SLN', 'Interpreter', 'tex');
grid off;
title(sprintf('r = %.2f, p = %.2g', cor_sc, p_sc), 'FontWeight', 'normal');

set(gca,'FontSize',7,'LineWidth',1,'TickLength',[0.01 0.01],'box','off')
set(gcf, 'Units','centimeters', 'Position',[5 5 6.5 15]);