% mainsim.m
%
% Figure 3E of:
%   Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
%   Distributed evidence accumulation across macaque large-scale neocortical
%   networks during perceptual decision making. Journal of Neuroscience.
%
% Licheng Zou, 2027


close all;clc;
rng(938193); %938197

load('subgraphData40.mat');
load('parietal.mat');

contrast=[0.02:0.02:0.2,0.25,0.3,0.35,0.4,0.5,0.6,0.8]; %contrast parameter

Areas=1:40;Nareas=length(Areas);G=0.40; %G is the global coupling strength

chr_data=zeros(1,length(contrast));

for luna=1:length(contrast)
    trial_number=100;actual_trial_number=trial_number;
    to_save=zeros(1,trial_number);
    c=contrast(luna);
    mu0=1*0.3;mu1=mu0*(1+c);mu2=mu0*(1-c);    
    for trial_index =1:trial_number
        par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal);
        bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
        Tpulse=0.35;
         
        Iext(1,1)=mu1; %selective input to V1 population 1
        Iext(2,1)=mu2; %selective input to V1 population 2
        Iext(1,8)=mu1; %selective input to MT population 1
        Iext(2,8)=mu2; %selective input to MT population 2
        
        %run the trial (lesionarea=0--> healthy brain):
        lesionarea=0;
        [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,c);

        r1_FEF=rate(1,end,9);r2_FEF=rate(2,end,9);
        FEF_magnitude=max(r1_FEF,r2_FEF);

        if FEF_magnitude>5 % to make sure decisions are consistent, otherwise the majority rule won't hold
            test_valid_trial=[];
        else
            test_valid_trial=1;
        end

        if test_valid_trial
            to_save(trial_index)=0;
            actual_trial_number=actual_trial_number-1;
        else
            multiplot;
            to_save(trial_index)=reaching_time;
        end
    end
    chr_data(luna)=sum(to_save)/actual_trial_number;
end

save('fig2g.mat', 'chr_data');