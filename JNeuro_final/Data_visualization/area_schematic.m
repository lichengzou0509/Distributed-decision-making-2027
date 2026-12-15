% area_schematic.m
%
% Figure S1B-E of:
%   Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
%   Distributed evidence accumulation across macaque large-scale neocortical
%   networks during perceptual decision making. Journal of Neuroscience.
%
% Data  : FLN and SLN from Markov et al. (2014) and Froudist-Walsh et al. (2021).
%
% Licheng Zou, 2027

close all;
load('subgraphData40.mat');
load('parietal.mat');

Areas=1:40;Nareas=length(Areas);
G=0.40; %G is the global coupling strength
par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal);
bringparam(par);

%% SLN
figure('Color','w','Position',[100 100 600 500]);

imagesc(sln);
axis square;

colormap(hot);
colorbar;

N = length(areaList);
xticks(1:N);
yticks(1:N);

xticklabels(areaList);
yticklabels(areaList);

set(gca, ...
    'FontSize',8, ...
    'TickLength',[0 0], ...
    'LineWidth',0.5, ...
    'Box','off');

xlabel('Source area');
ylabel('Target area');

cb = colorbar;
cb.FontSize = 8;
cb.Box = 'off';

caxis([min(sln(:)) max(sln(:))]);
set(gcf, 'Units','centimeters', 'Position',[5 5 13 13]);
%% FLN
figure('Color','w','Position',[100 100 600 500]);

imagesc(log10(fln));
axis square;

colormap(hot);
colorbar;

N = length(areaList);
xticks(1:N);
yticks(1:N);

xticklabels(areaList);
yticklabels(areaList);

set(gca, ...
    'FontSize',8, ...
    'TickLength',[0 0], ...
    'LineWidth',0.5, ...
    'Box','off');

xlabel('Source area');
ylabel('Target area');

cb = colorbar;
cb.FontSize = 8;
cb.Box = 'off';

set(gcf, 'Units','centimeters', 'Position',[5 5 13 13]);

%% We
figure('Color','w','Position',[100 100 600 500]);

imagesc(We);
axis square;

colormap(hot);
colorbar;

N = length(areaList);
xticks(1:N);
yticks(1:N);

xticklabels(areaList);
yticklabels(areaList);

set(gca, ...
    'FontSize',8, ...
    'TickLength',[0 0], ...
    'LineWidth',0.5, ...
    'Box','off');

xlabel('Source area');
ylabel('Target area');

cb = colorbar;
cb.FontSize = 8;
cb.Box = 'off';

caxis([min(We(:)) max(We(:))]);
set(gcf, 'Units','centimeters', 'Position',[5 5 13 13]);

%% Wi
figure('Color','w','Position',[100 100 600 500]);

imagesc(Wi);
axis square;

colormap(hot);
colorbar;

N = length(areaList);
xticks(1:N);
yticks(1:N);

xticklabels(areaList);
yticklabels(areaList);

set(gca, ...
    'FontSize',8, ...
    'TickLength',[0 0], ...
    'LineWidth',0.5, ...
    'Box','off');

xlabel('Source area');
ylabel('Target area');

cb = colorbar;
cb.FontSize = 8;
cb.Box = 'off';

caxis([min(Wi(:)) max(Wi(:))]);
set(gcf, 'Units','centimeters', 'Position',[5 5 13 13]);