% mainsim.m
%
% Figure 8D of:
%   Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
%   Distributed evidence accumulation across macaque large-scale neocortical
%   networks during perceptual decision making. Journal of Neuroscience.
%
% Sections G=0.40/0.42/0.38: left panel (then run plot_curve.m).
% Section "Phase diagram" + "Visualize": right panel.
%
% Licheng Zou, 2027

%% Single
format short;clear all;
close all;clc;

rng(938193); %938197

load('subgraphData40.mat'); %FLN and SLN, rank-ordered. Distances given in mm.
load('parietal.mat');

mu0=1*0.3;

Areas=1:40;Nareas=length(Areas);G=0.38; %G is the global coupling strength
Imin=0.1;Istep=0.01;Imax=1;Tpulse2=0.6;

pulse_start=1;

dist2=0.0;
Tpulse2=0.31;
rng(938191);
par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal);
bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
Tpulse=0.25;

Iext(1,1)=mu0;
Iext(1,8)=mu0;

%run the trial (lesionarea=0--> healthy brain:
lesionarea=0;
[rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,1,Tpulse2,dist2,0.125);

multiplot

%% case of intermediately distributed network, with G=0.40 
Areas=1:40;Nareas=length(Areas);G=0.40; %G is the global coupling strength
Imin=0.1;Istep=0.01;Imax=1;Tpulse2=0.6;

to_save_mediate=zeros(1,length(Imin:Istep:Imax));
pulse_start=1;

for dist2=Imin:Istep:Imax
    index=round((dist2-Imin+Istep)/Istep);
    for Tpulse2=pulse_start:-0.01:0
        rng(938191);
        par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal);
        bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
        Tpulse=0.25;

        Iext(1,1)=mu0;
        Iext(1,8)=mu0;

        %run the trial (lesionarea=0--> healthy brain):
        lesionarea=0;
        [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,1,Tpulse2,dist2,0.125);

        to_save_mediate(index)=Tpulse2;
        pulse_start=Tpulse2;

        if rate(1,end,35)>5
            break;
        end

    end
end

to_save_mediate=to_save_mediate+0.01;
save('onset_fixed_mediate', 'to_save_mediate')

%% case of strongly distributed network, with G=0.42
Areas=1:40;Nareas=length(Areas);G=0.42; %G is the global coupling strength

to_save_strong=zeros(1,length(Imin:Istep:Imax));
pulse_start=1;

for dist2=Imin:Istep:Imax
    index=round((dist2-Imin+Istep)/Istep);
    for Tpulse2=pulse_start:-0.01:0
        rng(938191);
        par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal);
        bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
        Tpulse=0.25;

        Iext(1,1)=mu0;
        Iext(1,8)=mu0;

        %run the trial (lesionarea=0--> healthy brain):
        lesionarea=0;
        [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,1,Tpulse2,dist2,0.125);

        to_save_strong(index)=Tpulse2;
        pulse_start=Tpulse2;

        if rate(1,end,35)>5
            break;
        end

    end
end

to_save_strong=to_save_strong+0.01;
save('onset_fixed_strong', 'to_save_strong')

%% case of weakly distributed network, with G=0.38
Areas=1:40;Nareas=length(Areas);G=0.38; %G is the global coupling strength

to_save_weak=zeros(1,length(Imin:Istep:Imax));
pulse_start=1;

for dist2=Imin:Istep:Imax
    index=round((dist2-Imin+Istep)/Istep);
    for Tpulse2=pulse_start:-0.01:0
        rng(938191);
        par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal);
        bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
        Tpulse=0.25;

        Iext(1,1)=mu0;
        Iext(1,8)=mu0;

        %run the trial (lesionarea=0--> healthy brain):
        lesionarea=0;
        [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,1,Tpulse2,dist2,0.125);

        to_save_weak(index)=Tpulse2;
        pulse_start=Tpulse2;

        if rate(1,end,35)>5
            break;
        end

    end
end

to_save_weak=to_save_weak+0.01;
save('onset_fixed_weak', 'to_save_weak')

%% Phase diagram (Fig 8D right)
format short; clear; close all; clc;

load('subgraphData40.mat');
load('parietal.mat');

mu0 = 0.3;
Areas = 1:40;
Nareas = length(Areas);

G_list = 0.37:0.01:0.43;
dist2_list = 0.1:0.01:1;
dis_onset = 0.125;

phase_matrix = zeros(length(G_list), length(dist2_list));

parfor i = 1:length(G_list)
    G = G_list(i);
    par = parameters(Areas, fln, sln, hierVals, G, nmda, gaba, myfit_parietal);

    local_result = zeros(1, length(dist2_list));
    pulse_start = 1;

    for j = 1:length(dist2_list)
        dist2 = dist2_list(j);

        % search downward from the previous threshold (carry-over)
        for Tpulse2 = pulse_start:-0.01:0
            rng(938191, 'threefry');
            Iext = zeros(3, Nareas);
            Iext(1,1) = mu0;
            Iext(1,8) = mu0;

            [rate, ~, ~] = trial(0, par, Iext, Nareas, 0.25, 1, Tpulse2, dist2, dis_onset);

            local_result(j) = Tpulse2 + 0.01;
            pulse_start = Tpulse2;
            if rate(1,end,35) > 5   % LIP keeps original choice: distractor not effective
                break;
            end
        end
    end

    phase_matrix(i,:) = local_result;
end

save('phase_diagram_G_dist2_Tpulse2.mat', 'phase_matrix', 'G_list', 'dist2_list');

%% Visualize
load('phase_diagram_G_dist2_Tpulse2.mat');

figure; clf;

data = phase_matrix;

data(data >= 1.01) = 1.01;
cmap = parula(256);
cmap(end,:) = [0 0 0];

imagesc(dist2_list, G_list, data);
set(gca,'YDir','normal');

colormap(cmap);
colorbar;

caxis([0 1.01]);

xlabel('Distractor strength (nA)');
ylabel('Global coupling strength');

set(gca, 'FontSize', 8, 'LineWidth', 1.0);
set(gcf,'Units','centimeters', 'Position', [5, 5, 17.1/2.7, 5]);
