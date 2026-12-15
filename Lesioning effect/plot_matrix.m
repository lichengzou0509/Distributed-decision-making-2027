% plot_matrix.m
%
% Figure 7C-D of:
%   Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
%   Distributed evidence accumulation across macaque large-scale neocortical
%   networks during perceptual decision making. Journal of Neuroscience.
%
% Run mainsim.m first to generate fig6.mat.
%
% Licheng Zou, 2027

clear all; clc; close all

load('subgraphData40.mat');
load('fig6.mat');

to_choose=[6 9 13 14 16 17 19:22 24:40];

selected_mean=all_together_mean(to_plot,to_choose); 
selected_var=all_together_var(to_plot,to_choose);selected_var=selected_var+0.0001; % small offset for display

avg_matrix=selected_mean';
std_matrix=selected_var';

%%
figure;
h2=imagesc(std_matrix);

xticks(1:length(to_choose)+1);xticklabels([areaList(8), areaList(to_choose)]);
yticks(1:length(to_choose));
yticklabels(areaList(to_choose));
colormap(sky);

set(gca,'xaxislocation','top');colorbar;
set(gcf, 'Units','centimeters', 'Position',[5 5 8.55 7]);

figure;
h3=imagesc(avg_matrix);

xticks(1:length(to_choose)+1);xticklabels([areaList(8), areaList(to_choose)]);
yticks(1:length(to_choose));
yticklabels(areaList(to_choose));
colormap(hot);

set(gca,'xaxislocation','top');colorbar;
set(gcf, 'Units','centimeters', 'Position',[5 5 8.55 7]);

%%
xtick_labels=areaList(to_plot);
figure('Position',[50,50,600,300]);

to_mean = mean(avg_matrix);
[sorted_to_mean, sorted_indices] = sort(to_mean, 'descend');

x_all = 1:length(sorted_to_mean);

hold on

% ===== Occipital =====
mask = ismember(to_plot(sorted_indices), Occipital);
scatter(x_all(mask), sorted_to_mean(mask), 20, [0.63 0.40 0.83], 'filled')

% ===== Temporal =====
mask = ismember(to_plot(sorted_indices), Temporal);
scatter(x_all(mask), sorted_to_mean(mask), 20, [0.86 0.86 0.86], 'filled')

% ===== Parietal =====
mask = ismember(to_plot(sorted_indices), Parietal);
scatter(x_all(mask), sorted_to_mean(mask), 20, [0.70 0.13 0.13], 'filled')

% ===== Frontal =====
mask = ismember(to_plot(sorted_indices), Frontal);
scatter(x_all(mask), sorted_to_mean(mask), 20, [0.92 0.56 0.33], 'filled')

% ===== Prefrontal =====
mask = ismember(to_plot(sorted_indices), Prefrontal);
scatter(x_all(mask), sorted_to_mean(mask), 20, [0.19 0.50 0.08], 'filled')

% ===== Limbic =====
mask = ismember(to_plot(sorted_indices), Limbic);
scatter(x_all(mask), sorted_to_mean(mask), 20, [0.10 0.10 0.44], 'filled')

xlim([1,28]);xlabel('Lesioned');
ylabel({'Mean ramping',' speed change'})
xticks(1:length(to_plot));xticklabels(xtick_labels(sorted_indices));

hleg = legend('Occipital','Temporal','Parietal','Frontal','Prefrontal','Limbic','Location','best');
set(hleg,'FontSize',7,'box','off');

format short g;
set(gca,'FontSize',7,'LineWidth',1,'TickLength',[0.01 0.01],'box','off')

set(gcf, 'Units','centimeters', 'Position',[5 5 8.55 4.0]);