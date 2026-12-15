% plot_curve.m
%
% Figure 8E (left) of:
%   Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
%   Distributed evidence accumulation across macaque large-scale neocortical
%   networks during perceptual decision making. Journal of Neuroscience.
%
% Run the G=0.38/0.40/0.42 sections of mainsim.m first.
%
% Licheng Zou, 2027

clc; clear all

load('duration_fixed_strong.mat')
load('duration_fixed_weak.mat')
load('duration_fixed_mediate.mat')
Istep=0.01;
dis_onset=0.02:0.01:0.26;

%% All
close all
figure('Position',[50,50,800,300]);hold all;
h1=plot(dis_onset(1,1:10).*1000, to_save_weak(1,1:10));
h2=plot(dis_onset(1,1:10).*1000, to_save_mediate(1,1:10));
h3=plot(dis_onset(1,1:10).*1000, to_save_strong(1,1:10));

set(h1, 'Color', [0, 0, 1]*0.25, 'LineWidth', 1);
set(h2, 'Color', [0, 0, 1]*0.5, 'LineWidth', 1);
set(h3, 'Color', [0, 0, 1]*1.0, 'LineWidth', 1);
set(gca, 'FontSize', 7, 'LineWidth', 1)

title('Fixed duration', 'FontSize', 8, 'FontWeight', 'normal');
ylabel({'Minimal distractor', 'strength (nA)'}, 'FontSize', 8);
xlabel({'Distractor onset (ms)'}, 'FontSize', 8);

xlim([19,111])
ylim([-0.1,2.1])
box off

legend({'Weak','Intermediate','Strong'}, 'Location', 'NorthWest', 'Box', 'off');
set(gcf,'Units','centimeters', 'Position', [5, 5, 17.1/2.7, 5]);
