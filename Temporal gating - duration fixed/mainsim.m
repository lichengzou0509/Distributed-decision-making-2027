% mainsim.m
%
% Figure 8E of:
%   Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
%   Distributed evidence accumulation across macaque large-scale neocortical
%   networks during perceptual decision making. Journal of Neuroscience.
%
% Sections G=0.40/0.42/0.38: left panel (then run plot_curve.m).
% Section "Phase diagram" + "Visualize": right panel.
%
% Licheng Zou, 2027

if isempty(gcp('nocreate'))
    parpool;
end

format short;clear all;
close all;clc;

rng(938193); %938197

load('subgraphData40.mat');
load('parietal.mat');

%% case of weakly distributed network, with G=0.38
format short;clear all;
close all;clc;

rng(938193); %938197

load('subgraphData40.mat');
load('parietal.mat');
mu0=1*0.3;

Areas=1:40;Nareas=length(Areas);G=0.38; %G is the global coupling strength

to_save_weak=zeros(1,length(0.02:0.01:0.26));
dis_start=0;

for dis_onset=0.02:0.01:0.26
    index=round((dis_onset-0.01)/0.01);
    for dist2=dis_start:0.01:2
        rng(938191);
        par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal);
        bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
        Tpulse=0.25;
    
        Iext(1,1)=mu0;
        Iext(1,8)=mu0;
    
        %run the trial (lesionarea=0--> healthy brain):
        lesionarea=0;
        [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,1,0.25,dist2,dis_onset);
        
        to_save_weak(index)=dist2;
        dis_start=dist2;
    
        if rate(1,end,35)<5.
            break;
        end

    end
end

to_save_weak=to_save_weak+0.01;
save('duration_fixed_weak', 'to_save_weak')

%% case of strongly distributed network, with G=0.42
mu0=1*0.3;

Areas=1:40;Nareas=length(Areas);G=0.42; %G is the global coupling strength

to_save_strong=zeros(1,length(0.02:0.01:0.26));
dis_start=0;

for dis_onset=0.02:0.01:0.26
    index=round((dis_onset-0.01)/0.01);
    for dist2=dis_start:0.01:2
        rng(938191);
        par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal);
        bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
        Tpulse=0.25;
    
        Iext(1,1)=mu0;
        Iext(1,8)=mu0;

        %run the trial (lesionarea=0--> healthy brain):
        lesionarea=0;
        [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,1,0.25,dist2,dis_onset);
        
        to_save_strong(index)=dist2;
        dis_start=dist2;
    
        if rate(1,end,35)<5.
            break;
        end

    end
end

to_save_strong=to_save_strong+0.01;
save('duration_fixed_strong', 'to_save_strong')

%% case of mediately distributed network, with G=0.40
mu0=1*0.3;

Areas=1:40;Nareas=length(Areas);G=0.40; %G is the global coupling strength

to_save_mediate=zeros(1,length(0.02:0.01:0.26));
dis_start=0;

for dis_onset=0.02:0.01:0.26
    index=round((dis_onset-0.01)/0.01);
    for dist2=dis_start:0.01:2
        rng(938191);
        par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal);
        bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
        Tpulse=0.25;
    
        Iext(1,1)=mu0;
        Iext(1,8)=mu0;
    
        %run the trial (lesionarea=0--> healthy brain):
        lesionarea=0;
        [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,1,0.25,dist2,dis_onset);
        
        to_save_mediate(index)=dist2;
        dis_start=dist2;
    
        if rate(1,end,35)<5.
            break;
        end

    end
end

to_save_mediate=to_save_mediate+0.01;
save('duration_fixed_mediate', 'to_save_mediate')
%% Phase diagram (Fig 8E right)
format short; clear; close all; clc;

load('subgraphData40.mat');
load('parietal.mat');

mu0 = 0.3;
Areas = 1:40;
Nareas = length(Areas);

G_list = 0.37:0.01:0.43;
dis_onset_list = 0.02:0.01:0.26;

phase_matrix = zeros(length(G_list), length(dis_onset_list));

parfor i = 1:length(G_list)
    G = G_list(i);
    par = parameters(Areas, fln, sln, hierVals, G, nmda, gaba, myfit_parietal);

    local_result = zeros(1, length(dis_onset_list));
    dis_start = 0;

    for j = 1:length(dis_onset_list)
        dis_onset = dis_onset_list(j);

        % search upward from the previous threshold (carry-over)
        for dist2 = dis_start:0.01:2
            rng(938191, 'threefry');
            Iext = zeros(3, Nareas);
            Iext(1,1) = mu0;
            Iext(1,8) = mu0;

            [rate, ~, ~] = trial(0, par, Iext, Nareas, 0.25, 1, 0.25, dist2, dis_onset);

            local_result(j) = dist2 + 0.01;
            dis_start = dist2;
            if rate(1,end,35) < 5   % LIP loses original choice: distractor effective
                break;
            end
        end
    end

    phase_matrix(i,:) = local_result;
end

save('phase_diagram_G_dis_onset.mat', 'phase_matrix', 'G_list', 'dis_onset_list');
%% Visualize the matrix
load('phase_diagram_G_dis_onset.mat');

figure; clf;

data = phase_matrix;

mask_black = (data >= 2);

data_plot = data;
data_plot(mask_black) = NaN;

imagesc(dis_onset_list.*1000, G_list, data_plot);
set(gca, 'YDir', 'normal');
hold on;

cmap = parula(256);
colormap(cmap);

colorbar;
caxis([0 2]);

h_black = imagesc(dis_onset_list.*1000, G_list, mask_black);
set(h_black, 'AlphaData', mask_black);
colormap(gca, cmap);

set(h_black, 'CDataMapping', 'scaled');
colormap(gca, cmap);
hold on;

[row, col] = find(mask_black);
for k = 1:length(row)
    x = dis_onset_list(col(k)).*1000;
    y = G_list(row(k));
    
    dx = 1000.*(dis_onset_list(2) - dis_onset_list(1))/2;
    dy = (G_list(2) - G_list(1))/2;
    
    rectangle('Position', [x-dx, y-dy, 2*dx, 2*dy], ...
              'FaceColor', 'k', 'EdgeColor', 'none');
end

xlabel('Distractor onset (ms)');
ylabel('Global coupling strength');

set(gca, 'FontSize', 8, 'LineWidth', 1.0);
set(gcf,'Units','centimeters', 'Position', [5, 5, 17.1/2.7, 5]);
