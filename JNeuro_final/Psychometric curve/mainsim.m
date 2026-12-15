% mainsim.m
%
% Figure 3D of:
%   Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
%   Distributed evidence accumulation across macaque large-scale neocortical
%   networks during perceptual decision making. Journal of Neuroscience.
%
% Licheng Zou, 2027

close all;clc;

load('subgraphData40.mat');
load('parietal.mat');

contrast=[0:0.02:0.2,0.25];

Areas=1:40;Nareas=length(Areas);G=0.40; %G is the global coupling strength

psy_data=zeros(length(contrast),4);
psy_data(:,1)=contrast;

for i=1:length(contrast)
    trial_number=50;
    actual_trial_number=trial_number;
    sum_up=[0,0];c=contrast(i);
    mu0=1*0.3;mu1=mu0*(1+c);mu2=mu0*(1-c);    
    for j =1:trial_number
        par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal);
        bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
        Tpulse=0.35;
         
        Iext(1,1)=mu1; %selective input to V1 population 1
        Iext(2,1)=mu2; %selective input to V1 population 2
        Iext(1,8)=mu1; %selective input to MT population 1
        Iext(2,8)=mu2; %selective input to MT population 2
        
        %run the trial (lesionarea=0--> healthy brain):
        lesionarea=0; %1: V1 lesion; 8: MT lesion
        [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse,c);
        
        r1_FEF=rate(1,end,9);r2_FEF=rate(2,end,9); % firing rate of FEF
        FEF_magnitude=max(r1_FEF,r2_FEF);

        if FEF_magnitude>5
            test_valid_trial=[];
        else
            test_valid_trial=1;
        end

        if test_valid_trial
            actual_trial_number=actual_trial_number-1;
            sum_up(1)=sum_up(1)+0.5;
            sum_up(2)=sum_up(2)+0.5;
        else
            if FEF_magnitude==r1_FEF
                sum_up(1)=sum_up(1)+1;
            else
                sum_up(2)=sum_up(2)+1;
            end
        end
    end

    to_save=sum_up/trial_number;
    psy_data(i,2:3)=to_save;
    psy_data(i,4)=actual_trial_number;
end

save('fig2f.mat', 'psy_data');