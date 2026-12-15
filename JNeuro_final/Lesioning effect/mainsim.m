% mainsim.m
%
% Figure 7C-D of:
%   Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
%   Distributed evidence accumulation across macaque large-scale neocortical
%   networks during perceptual decision making. Journal of Neuroscience.
%
% Licheng Zou, 2027

format short;clear all;
close all;clc;

rng(938193); %938197

load('subgraphData40.mat'); %FLN and SLN, rank-ordered. Distances given in mm.
load('parietal.mat');

contrast=1;

mu0=1*0.3;
mu1=mu0*(1+contrast);
mu2=mu0*(1-contrast);

all_together_mean=zeros(40,40);
all_together_var=zeros(40,40);

chosenones=[6 9 13 14 16 17 19:22 24:40];
to_plot = [8 chosenones];

for trial_index=1:length(to_plot)
    trial_number=20;
    fail_trial_number=0;

    Areas=1:40;Nareas=length(Areas);G=0.40; %G is the global coupling strength
    to_lesion=to_plot(trial_index);
    to_choose=chosenones;to_choose(to_choose==to_lesion)=[];
    total_ramping_speed=zeros(trial_number,Nareas,3);

    for roy =1:trial_number
        par=parameters(Areas,fln,sln,hierVals,G,nmda,gaba,myfit_parietal);
        bringparam(par);Iext=zeros(3,Nareas); %Tpulse= pulse duration in seconds.
        Tpulse=0.35;

        Iext(1,1)=mu1; %selective fast input to V1 (WM) population 1
        Iext(2,1)=mu2; %selective fast input to V1 (WM) population 2

        Iext(1,8)=mu1; %selective fast input to MT (WM) population 1
        Iext(2,8)=mu2; %selective fast input to MT (WM) population 2

        %run the trial (lesionarea=0--> healthy brain:
        lesionarea=to_lesion;
        random_seed = randi(1e6);rng(random_seed);
        [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse);

        if 1+1<3
            generate_results;
            save_ramping_speed_lesion=save_ramping_speed;
            save_reaching_time_lesion=save_reaching_time;
            save_winning_onset_lesion=save_winning_onset;
            save_winning_rate_lesion=save_winning_rate;

            % now we compare with zero lesion trial
            lesionarea=[0];
            rng(random_seed);
            [rate,totalinput2,totalinput3]=trial(lesionarea,par,Iext,Nareas,Tpulse);
            if 2+2>3
                generate_results;
                save_ramping_speed(to_lesion)=0;
                overall_change=(save_ramping_speed_lesion-save_ramping_speed)./(save_ramping_speed+0.00000001);

                if any(abs(overall_change)>5)
                    fail_trial_number=fail_trial_number+1;
                    continue
                end

                total_ramping_speed(roy-fail_trial_number,:,1)=overall_change;
                total_ramping_speed(roy-fail_trial_number,:,2)=save_ramping_speed_lesion;
                total_ramping_speed(roy-fail_trial_number,:,3)=save_ramping_speed;

            else
                fail_trial_number=fail_trial_number+1;
            end

        else
            fail_trial_number=fail_trial_number+1;
        end

    end


    to_do=total_ramping_speed(1:end-fail_trial_number,to_choose,1);
    to_sigma=std(to_do,1);to_mean=mean(to_do,1);

    % save all ramping speed results
    to_save_all_mean=zeros(1,40);
    to_save_all_mean(to_choose)=to_mean;
    all_together_mean(to_lesion,:)=to_save_all_mean;

    to_save_all_var=zeros(1,40);
    to_save_all_var(to_choose)=to_sigma;
    all_together_var(to_lesion,:)=to_save_all_var;

end

filename=sprintf('fig6.mat');
save(filename, 'all_together_mean','all_together_var','to_plot','to_choose');