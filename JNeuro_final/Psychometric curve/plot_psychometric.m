% plot_psychometric.m
%
% Figure 3D of:
%   Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
%   Distributed evidence accumulation across macaque large-scale neocortical
%   networks during perceptual decision making. Journal of Neuroscience.
%
% Licheng Zou, 2027

close all;

%% Intact brain plot psychometric curve
load('fig2f.mat')
psy_data_intact = psy_data;

x=[-100 -25 -20:2:20 25 100];
y_intact=zeros(1,length(x));
y_intact(1)=0;y_intact(length(y_intact))=1;
y_intact(13:1:24)=psy_data_intact(1:12,2);
y_intact(2:12)=1-psy_data_intact(12:-1:2,2);

% Experimental data (Roitman and Shadlen, 2002) are not included; extract them
% from the original paper and save as:
%   experiment_contrast.mat : variable a, coherence levels in % (column vector)
%   experiment_accuracy.mat : variable b, fraction correct at each coherence (column vector)
load('experiment_contrast.mat');
load('experiment_accuracy.mat');

x_data=[-flip(a)' 0 a'];
y2=[1-flip(b)' 0.5 b'];
ffit2 = fitPsyche(x_data, y2, 'GLM');

% fit the psychometric curve
ffitintact = fitPsyche(x, y_intact, 'GLM');
figure('Position',[50,50,800,300]);hold all;
h1=plotPsyche(ffitintact);
hold on;
h2=plotPsyche(ffit2);
% hold on;
h3=scatter(x_data,y2);
set(h1, 'Color', 'blue', 'LineWidth', 1.2);

set(h2, 'Color', [0 0.5 0], ...
        'LineStyle', '--', ...
        'LineWidth', 1.2);

set(h3, 'MarkerEdgeColor', [0 0.5 0], ...
        'SizeData', 12, ...
        'LineWidth', 1);

set(gca, 'FontSize', 7);
xlabel('Coherence (%)', 'FontSize', 8);
ylabel('Accuracy', 'FontSize', 8);
xlim([1,100]);xticks([1 10 50 100]);xticklabels({'10^0', '10^1', '', '10^2'});
yticks([0.6 0.8 1]);yticklabels({'0.6' '' '1'})
set(gca, 'LineWidth', 1);

set(gca, 'XScale', 'log');
set(gcf, 'Units', 'centimeters');
set(gcf, 'Position', [5, 5, 4.275, 5.05]);

box off;