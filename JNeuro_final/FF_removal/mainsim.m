% mainsim.m
%
% Figure 6B-C and Figure S8 of:
%   Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
%   Distributed evidence accumulation across macaque large-scale neocortical
%   networks during perceptual decision making. Journal of Neuroscience.
%
% Licheng Zou, 2027

%% Visual
close all;
clc;
rng(938191); %938197

load('subgraphData40.mat');
load('parietal.mat');

contrast=1; %contrast parameter
associations=[9 10 13 14 16 17 19:22 24:40];

mu0=1*0.3;
mu1=mu0*(1+contrast);
mu2=mu0*(1-contrast);

trial_number=1;
Areas=1:40;Nareas=length(Areas);G=0.40; %G is the global coupling strength

to_keep = [1,2,3,6,8];

figure('Position',[50,50,800,400]);

for roy =1:trial_number
    par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal,to_keep);
    bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
    Tpulse=0.35;
    
    Iext(1,1)=mu1; %selective fast input to V1 population 1
    Iext(2,1)=mu2; %selective fast input to V1 population 2

    Iext(1,8)=mu1; %selective fast input to MT population 1
    Iext(2,8)=mu2; %selective fast input to MT population 2

    
    %run the trial (lesionarea=0--> healthy brain:
    lesionarea=[0]; 
    [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,contrast);

    plot_figure = 6;
    multiplot;
end

%% Visual+LIP
close all;
clc;
rng(938191); %938197

load('subgraphData40.mat');
load('parietal.mat');

contrast=1; %contrast parameter
associations=[9 10 13 14 16 17 19:22 24:40];

mu0=1*0.3;
mu1=mu0*(1+contrast);
mu2=mu0*(1-contrast);

trial_number=1;
Areas=1:40;Nareas=length(Areas);G=0.40; %G is the global coupling strength

to_keep = [1,2,3,6,8,35];

figure('Position',[50,50,800,400]);

for roy =1:trial_number
    par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal,to_keep);
    bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
    Tpulse=0.35;
    
    Iext(1,1)=mu1; %selective fast input to V1 population 1
    Iext(2,1)=mu2; %selective fast input to V1 population 2

    Iext(1,8)=mu1; %selective fast input to MT population 1
    Iext(2,8)=mu2; %selective fast input to MT population 2

    
    %run the trial (lesionarea=0--> healthy brain:
    lesionarea=[0]; 
    [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,contrast);

    plot_figure = 6;
    multiplot;
end

%% Visual+LIP+TEpd 
close all;
clc;
rng(938191); %938197

load('subgraphData40.mat');
load('parietal.mat');

contrast=1; %contrast parameter
associations=[9 10 13 14 16 17 19:22 24:40];

mu0=1*0.3;
mu1=mu0*(1+contrast);
mu2=mu0*(1-contrast);

trial_number=1;
Areas=1:40;Nareas=length(Areas);G=0.40; %G is the global coupling strength

to_keep = [1,2,3,6,8,35,27];

figure('Position',[50,50,800,400]);

for roy =1:trial_number
    par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal,to_keep);
    bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
    Tpulse=0.35;
    
    Iext(1,1)=mu1; %selective fast input to V1 population 1
    Iext(2,1)=mu2; %selective fast input to V1 population 2

    Iext(1,8)=mu1; %selective fast input to MT population 1
    Iext(2,8)=mu2; %selective fast input to MT population 2

    
    %run the trial (lesionarea=0--> healthy brain:
    lesionarea=[0]; 
    [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,contrast);

    plot_figure = 6;
    multiplot;
end

%% Visual+LIP+TEpd+9/46d
close all;
clc;
rng(938191); %938197

load('subgraphData40.mat');
load('parietal.mat');

contrast=1; %contrast parameter
associations=[9 10 13 14 16 17 19:22 24:40];

mu0=1*0.3;
mu1=mu0*(1+contrast);
mu2=mu0*(1-contrast);

trial_number=1;
Areas=1:40;Nareas=length(Areas);G=0.40; %G is the global coupling strength

to_keep = [1,2,3,6,8,35,27,26];

figure('Position',[50,50,800,400]);

for roy =1:trial_number
    par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal,to_keep);
    bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
    Tpulse=0.35;
    
    Iext(1,1)=mu1; %selective fast input to V1 population 1
    Iext(2,1)=mu2; %selective fast input to V1 population 2

    Iext(1,8)=mu1; %selective fast input to MT population 1
    Iext(2,8)=mu2; %selective fast input to MT population 2

    
    %run the trial (lesionarea=0--> healthy brain:
    lesionarea=[0]; 
    [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,contrast);

    plot_figure = 6;
    multiplot;
end

%% Visual+LIP+TEpd+STPc
close all;
clc;
rng(938191); %938197

load('subgraphData40.mat');
load('parietal.mat');

contrast=1; %contrast parameter
associations=[9 10 13 14 16 17 19:22 24:40];

mu0=1*0.3;
mu1=mu0*(1+contrast);
mu2=mu0*(1-contrast);

trial_number=1;
Areas=1:40;Nareas=length(Areas);G=0.40; %G is the global coupling strength

to_keep = [1,2,3,6,8,35,27,16];

figure('Position',[50,50,800,400]);

for roy =1:trial_number
    par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal,to_keep);
    bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
    Tpulse=0.35;
    
    Iext(1,1)=mu1; %selective fast input to V1 population 1
    Iext(2,1)=mu2; %selective fast input to V1 population 2

    Iext(1,8)=mu1; %selective fast input to MT population 1
    Iext(2,8)=mu2; %selective fast input to MT population 2

    
    %run the trial (lesionarea=0--> healthy brain:
    lesionarea=[0]; 
    [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,contrast);

    plot_figure = 6;
    multiplot;
end

%% Visual+LIP+TEpd+9/46d+STPc+7B
close all;
clc;
rng(938191); %938197

load('subgraphData40.mat');
load('parietal.mat');

contrast=1; %contrast parameter
associations=[9 10 13 14 16 17 19:22 24:40];

mu0=1*0.3;
mu1=mu0*(1+contrast);
mu2=mu0*(1-contrast);

trial_number=1;
Areas=1:40;Nareas=length(Areas);G=0.40; %G is the global coupling strength

to_keep = [1,2,3,6,8,35,27,26,16,32];

figure('Position',[50,50,800,400]);

for roy =1:trial_number
    par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal,to_keep);
    bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
    Tpulse=0.35;
    
    Iext(1,1)=mu1; %selective fast input to V1 population 1
    Iext(2,1)=mu2; %selective fast input to V1 population 2

    Iext(1,8)=mu1; %selective fast input to MT population 1
    Iext(2,8)=mu2; %selective fast input to MT population 2

    
    %run the trial (lesionarea=0--> healthy brain:
    lesionarea=[0]; 
    [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,contrast);

    plot_figure = 6;
    multiplot;
end

%% Firing rate trajactory
load('subgraphData40.mat');
load('parietal.mat');
dt = 0.5e-3; triallength = 10; Tmin = dt; Tmax = triallength; time = Tmin:dt:Tmax;
contrast = 1; % contrast parameter
associations = [9 10 13 14 16 17 19:22 24:40];

mu0 = 1 * 0.3;
mu1 = mu0 * (1 + contrast);
mu2 = mu0 * (1 - contrast);

trial_number = 1;
Areas = 1:40; Nareas = length(Areas); G = 0.40; % G is the global coupling strength

target_to_keep = [1 8 2 3 6 35 27 16];

figure('Position', [50, 50,1200, 700]);

for n = 1:length(target_to_keep)
    to_keep = target_to_keep(1:n);

    seq_str = areaList{target_to_keep(1)};
    for i = 2:n
        seq_str = [seq_str, ', ', areaList{target_to_keep(i)}];
    end

    for roy = 1:trial_number
        par = parameters(Areas, fln, sln, hierVals, G, nmda, gaba, myfit_parietal, to_keep);
        bringparam(par);
        Iext = zeros(3, Nareas);
        Tpulse = 0.35;

        Iext(1,1) = mu1;
        Iext(2,1) = mu2;
        Iext(1,8) = mu1;
        Iext(2,8) = mu2;

        lesionarea = [0];
        [rate, totalinput2, totalinput3] = trial(lesionarea, par, Iext, Nareas, Tpulse, contrast);

        rate_asso = 0.5 * (rate(1, Tmin/dt:Tmax/dt, associations) + rate(2, Tmin/dt:Tmax/dt, associations));
        rate_asso = squeeze(rate_asso);
        mean_asso_rate = mean(rate_asso, 2);

        plot(time(1:10:end) - 4, mean_asso_rate(1:10:end), 'LineWidth', 2.0, ...
             'DisplayName', ['$', seq_str, '$']); hold on;
    end
end

set(gca, 'FontSize', 18, 'LineWidth', 3)
xlim([-0.1 3.1]);
xlabel('Time (s)', 'FontSize', 24);
ylabel('Average rate of assoc.', 'FontSize', 24);
box off

%% Bar plot
close all;

y = [0, 1, 2];
x_labels = {'V. A.', 'V. A. + LIP + TEpd', 'V. A. + Accum.'};

figure('Position', [50, 50, 500, 400]);
bar(y, 'FaceColor', [0.7 0.7 0.7]);

set(gca, 'XTick', 1:3, 'XTickLabel', x_labels, 'FontSize', 7);
xlim([0.9,3.5])
ylabel({'Number of', 'recovered decisive areas'}, 'FontSize', 8);
ylim([0 2.5]);xlabel('Long-range E-E retained', 'FontSize', 8, 'Units', 'normalized');
yticks([0,1,2])
box off;text(1, 2.3, 'V. A. = Visual areas', 'FontSize', 7);
set(gca,'LineWidth', 1)
xtickangle(15);

%% Shuffling study -- accum+STPC
rng(938191);
original_target = [1 8 2 3 6 35 27 16];
original_to_keep = original_target;

par = parameters(Areas, fln, sln, hierVals, G, nmda, gaba, myfit_parietal, original_to_keep);
bringparam(par);
Iext = zeros(3, Nareas);
Tpulse = 0.35;

Iext(1,1) = mu1; Iext(2,1) = mu2;
Iext(1,8) = mu1; Iext(2,8) = mu2;

[rate, ~, ~] = trial([0], par, Iext, Nareas, Tpulse, contrast);
rate_asso = 0.5 * (rate(1,Tmin/dt:Tmax/dt,associations) + rate(2,Tmin/dt:Tmax/dt,associations));
rate_asso = squeeze(rate_asso);
rate_asso_delay = squeeze(rate_asso(end,:));
sum_asso_rate_origi = sum(rate_asso_delay);

save('data_accum_stpc_original.mat', 'sum_asso_rate_origi', '-v7.3');

%% Now shuffle
num_shuffles = 1000;
persistent_scores_shuffled = zeros(1, num_shuffles);

for s = 1:num_shuffles
    rest_areas = setdiff(1:40, [1 8]);
    rand_rest = rest_areas(randperm(length(rest_areas), 6));
    shuffled_to_keep = [1 8 rand_rest];
    
    par = parameters(Areas, fln, sln, hierVals, G, nmda, gaba, myfit_parietal, shuffled_to_keep);
    bringparam(par);
    Iext = zeros(3, Nareas);
    Tpulse = 0.35;
    
    Iext(1,1) = mu1; Iext(2,1) = mu2;
    Iext(1,8) = mu1; Iext(2,8) = mu2;

    [rate, ~, ~] = trial([0], par, Iext, Nareas, Tpulse, contrast);
    rate_asso = 0.5 * (rate(1,Tmin/dt:Tmax/dt,associations) + rate(2,Tmin/dt:Tmax/dt,associations));
    rate_asso = squeeze(rate_asso);
    rate_asso_delay = squeeze(rate_asso(end,:));
    sum_asso_rate_origi = sum(rate_asso_delay);
    
    persistent_scores_shuffled(s) = sum_asso_rate_origi;
end

save('data_accum_stpc.mat', 'persistent_scores_shuffled', '-v7.3');

%% Shuffling study -- accum
rng(938191);
original_target = [1 8 2 3 6 35 27];
original_to_keep = original_target;

par = parameters(Areas, fln, sln, hierVals, G, nmda, gaba, myfit_parietal, original_to_keep);
bringparam(par);
Iext = zeros(3, Nareas);
Tpulse = 0.35;

Iext(1,1) = mu1; Iext(2,1) = mu2;
Iext(1,8) = mu1; Iext(2,8) = mu2;

[rate, ~, ~] = trial([0], par, Iext, Nareas, Tpulse, contrast);
rate_asso = 0.5 * (rate(1,Tmin/dt:Tmax/dt,associations) + rate(2,Tmin/dt:Tmax/dt,associations));
rate_asso = squeeze(rate_asso);

rate_asso_delay = squeeze(rate_asso(end,:));
sum_asso_rate_origi = sum(rate_asso_delay);
save('data_accum_original.mat', 'sum_asso_rate_origi', '-v7.3');

%% Now shuffl
rng(938191);
num_shuffles = 1000;
persistent_scores_shuffled = zeros(1, num_shuffles);

for s = 1:num_shuffles
    rest_areas = setdiff(1:40, [1 8]);
    rand_rest = rest_areas(randperm(length(rest_areas), 5));
    shuffled_to_keep = [1 8 rand_rest];
    
    par = parameters(Areas, fln, sln, hierVals, G, nmda, gaba, myfit_parietal, shuffled_to_keep);
    bringparam(par);
    Iext = zeros(3, Nareas);
    Tpulse = 0.35;
    
    Iext(1,1) = mu1; Iext(2,1) = mu2;
    Iext(1,8) = mu1; Iext(2,8) = mu2;

    [rate, ~, ~] = trial([0], par, Iext, Nareas, Tpulse, contrast);
    rate_asso = 0.5 * (rate(1,Tmin/dt:Tmax/dt,associations) + rate(2,Tmin/dt:Tmax/dt,associations));
    rate_asso = squeeze(rate_asso);
    rate_asso_delay = squeeze(rate_asso(end,:));
    sum_asso_rate_origi = sum(rate_asso_delay);
    
    persistent_scores_shuffled(s) = sum_asso_rate_origi;
end

save('data_accum.mat', 'persistent_scores_shuffled', '-v7.3');