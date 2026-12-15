% plot_curve.m
%
% Figure 8D (left) of:
%   Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
%   Distributed evidence accumulation across macaque large-scale neocortical
%   networks during perceptual decision making. Journal of Neuroscience.
%
% Run the G=0.38/0.40/0.42 sections of mainsim.m first.
%
% Licheng Zou, 2027

clc; clear all

load('onset_fixed_mediate.mat')
load('onset_fixed_weak.mat')
load('onset_fixed_strong.mat')
Istep=0.01;

dist2=0.1:Istep:1;

%% Plot together
close all
figure('Position',[50,50,800,300]);hold all;
h1=plot(dist2(1,40:end), to_save_weak(1,40:end).*1000);
h2=plot(dist2(1,40:end), to_save_mediate(1,40:end).*1000);
h3=plot(dist2(1,40:end), to_save_strong(1,40:end).*1000);

set(h1, 'Color', [0 0.5 0] * 0.5, 'LineWidth', 1);
set(h3, 'Color', [0 0.5 0] * 1.5, 'LineWidth', 1);
set(h2, 'Color', [0 0.5 0], 'LineWidth', 1);

set(gca, 'FontSize', 7, 'LineWidth', 1)
xlim([0.47,1.01]);ylim([-50,800])
ylabel({'Minimal distractor', 'duration (ms)'}, 'FontSize', 8);
xlabel({'Distractor strength (nA)'}, 'FontSize', 8);
title('Fixed onset', 'FontSize', 7, 'FontWeight', 'normal');
box off

legend({'Weak','Intermediate','Strong'}, 'Location', 'NorthEast', 'Box', 'off');
set(gcf,'Units','centimeters', 'Position', [5, 5, 17.1/2.7, 5]);