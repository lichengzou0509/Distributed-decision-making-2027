% mainsim.m
%
% Figure 3A-B of:
%   Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
%   Distributed evidence accumulation across macaque large-scale neocortical
%   networks during perceptual decision making. Journal of Neuroscience.
%
% Licheng Zou, 2027

close all;clc;

load('subgraphData40.mat');
load('parietal.mat');

%% Plot all the regions
rng(938193); %938197
contrast=0.05; %contrast parameter

mu0 = 0.3;

mu1=mu0*(1+contrast);
mu2=mu0*(1-contrast);

trial_number=1;
actual_trial_number=trial_number;

Areas=1:40;Nareas=length(Areas);
G=0.40; %G is the global coupling strength

for roy =1:trial_number
    par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal);
    bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
    Tpulse=0.35;
    
    Iext(1,1)=mu1; %selective fast input to V1 population 1
    Iext(2,1)=mu2; %selective fast input to V1 population 2

    Iext(1,8)=mu1; %selective fast input to MT population 1
    Iext(2,8)=mu2; %selective fast input to MT population 2
    
    %run the trial (lesionarea=0--> healthy brain:
    lesionarea=[0];
    [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,contrast);
    
    multiplot(40, areaList, dt, triallength, rate, par);
    % multiplot(20, areaList, dt, triallength, rate, par);
    % multiplot(6, areaList, dt, triallength, rate, par);
end

%% Plot the LIP
rng(938193); %938197
contrast=0.9; %contrast parameter

mu0 = 0.3;

mu1=mu0*(1+contrast);
mu2=mu0*(1-contrast);

trial_number=1;
actual_trial_number=trial_number;

Areas=1:40;Nareas=length(Areas);
G=0.40; %G is the global coupling strength

for roy =1:trial_number
    par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal);
    bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
    Tpulse=0.35;
    
    Iext(1,1)=mu1; %selective fast input to V1 population 1
    Iext(2,1)=mu2; %selective fast input to V1 population 2

    Iext(1,8)=mu1; %selective fast input to MT population 1
    Iext(2,8)=mu2; %selective fast input to MT population 2
    
    %run the trial (lesionarea=0--> healthy brain:
    lesionarea=[0];
    [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,contrast);
    
    plot_LIP;
end

rng(938193); %938197
contrast=0.01; %contrast parameter

mu0 = 0.3;

mu1=mu0*(1+contrast);
mu2=mu0*(1-contrast);

trial_number=1;
actual_trial_number=trial_number;

Areas=1:40;Nareas=length(Areas);
G=0.40; %G is the global coupling strength

for roy =1:trial_number
    par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal);
    bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
    Tpulse=0.35;
    
    Iext(1,1)=mu1; %selective fast input to V1 population 1
    Iext(2,1)=mu2; %selective fast input to V1 population 2

    Iext(1,8)=mu1; %selective fast input to MT population 1
    Iext(2,8)=mu2; %selective fast input to MT population 2
    
    %run the trial (lesionarea=0--> healthy brain:
    lesionarea=[0];
    [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,contrast);
    
    plot_LIP;
end

%% Plot the MT
rng(938193); %938197
contrast=0.9; %contrast parameter

mu0 = 0.3;

mu1=mu0*(1+contrast);
mu2=mu0*(1-contrast);

trial_number=1;
actual_trial_number=trial_number;

Areas=1:40;Nareas=length(Areas);
G=0.40; %G is the global coupling strength

for roy =1:trial_number
    par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal);
    bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
    Tpulse=0.35;
    
    Iext(1,1)=mu1; %selective fast input to V1 population 1
    Iext(2,1)=mu2; %selective fast input to V1 population 2

    Iext(1,8)=mu1; %selective fast input to MT population 1
    Iext(2,8)=mu2; %selective fast input to MT population 2
    
    %run the trial (lesionarea=0--> healthy brain:
    lesionarea=[0];
    [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,contrast);
    
    plot_MT;
end

rng(938193); %938197
contrast=0.01; %contrast parameter

mu0 = 0.3;

mu1=mu0*(1+contrast);
mu2=mu0*(1-contrast);

trial_number=1;
actual_trial_number=trial_number;

Areas=1:40;Nareas=length(Areas);
G=0.40; %G is the global coupling strength

for roy =1:trial_number
    par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal);
    bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
    Tpulse=0.35;
    
    Iext(1,1)=mu1; %selective fast input to V1 population 1
    Iext(2,1)=mu2; %selective fast input to V1 population 2

    Iext(1,8)=mu1; %selective fast input to MT population 1
    Iext(2,8)=mu2; %selective fast input to MT population 2
    
    %run the trial (lesionarea=0--> healthy brain:
    lesionarea=[0];
    [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,contrast);
    
    plot_MT;
end