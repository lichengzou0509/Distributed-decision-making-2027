% mainsim.m
%
% Figure 4F-H of:
%   Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
%   Distributed evidence accumulation across macaque large-scale neocortical
%   networks during perceptual decision making. Journal of Neuroscience.
%
% Licheng Zou, 2027

load('subgraphData40.mat');
load('parietal.mat');
Areas=1:40; Nareas=length(Areas); Tpulse=0.35;

%% Phase diagram for indecisive, evidence-accmulation, spontaneous runaway trials
%% Phase diagram - baseline
rng(938193); %938197
g_list = 0.3:0.01:0.5;
mu0_list = 0.01:0.02:0.6;

trial_number = 500;
seed = randi(1e6, trial_number, 1);
c = 0.01; % difficult task

ratio_indecisive = zeros(length(g_list), length(mu0_list));
ratio_decision   = zeros(length(g_list), length(mu0_list));
ratio_violence   = zeros(length(g_list), length(mu0_list));

association_areas=[9 13 14 16 17 19:22 24:40];

if isempty(gcp('nocreate'))
    parpool;
end

for g_index = 1:length(g_list)
    local_indecisive = zeros(1, length(mu0_list));
    local_decision   = zeros(1, length(mu0_list));
    local_violence   = zeros(1, length(mu0_list));

    for mu_index = 1:length(mu0_list)

        mu0 = mu0_list(mu_index);

        indecisive_count = 0;
        decision_count   = 0;
        violence_count   = 0;

        par = parameters(Areas,fln,sln,hierVals,g_list(g_index),nmda,gaba,myfit_parietal);
        bringparam(par);

        parfor t = 1:trial_number
            rng(seed(t));

            mu1 = mu0*(1+c);
            mu2 = mu0*(1-c);

            Iext = zeros(3,Nareas);

            Iext(1,1)=mu1; Iext(2,1)=mu2;
            Iext(1,8)=mu1; Iext(2,8)=mu2;

            lesionarea = [];

            [rate,~,~] = trial(lesionarea,par,Iext,Nareas,Tpulse,c);

            r1_pre = rate(1,7990,association_areas);
            r2_pre = rate(2,7990,association_areas);

            if length(find(r1_pre + r2_pre > 8)) > 1
                violence_count = violence_count + 1;
                continue;
            end

            r1_end = rate(1,end,association_areas);
            r2_end = rate(2,end,association_areas);

            r_diff = abs(r1_end - r2_end);

            % ---------- indecisive ----------
            if length(find(r_diff < 5)) > 10
                indecisive_count = indecisive_count + 1;

            % ---------- decision ----------
            else
                decision_count = decision_count + 1;
            end

        end

        local_indecisive(mu_index) = indecisive_count / trial_number;
        local_decision(mu_index)   = decision_count   / trial_number;
        local_violence(mu_index)   = violence_count   / trial_number;

    end

    ratio_indecisive(g_index, :) = local_indecisive;
    ratio_decision(g_index, :)   = local_decision;
    ratio_violence(g_index, :)   = local_violence;

end

save('ind_dec_vio.mat', 'ratio_indecisive', 'ratio_violence', "ratio_decision");

%% Phase diagram - visualization
g_list = 0.3:0.01:0.5;
mu0_list = 0.01:0.02:0.6;
load('ind_dec_vio.mat', 'ratio_indecisive', 'ratio_violence', 'ratio_decision');
phase = zeros(size(ratio_decision));

for i = 1:size(phase,1)
    for j = 1:size(phase,2)

        [~, idx] = max([ ...
            ratio_indecisive(i,j), ...
            ratio_decision(i,j), ...
            ratio_violence(i,j) ]);

        phase(i,j) = idx; 
        % 1 = indecisive
        % 2 = decision
        % 3 = violence
    end
end

[mu_fine, g_fine] = meshgrid( ...
    linspace(min(mu0_list), max(mu0_list), 200), ...
    linspace(min(g_list), max(g_list), 200));

phase_interp = interp2(mu0_list, g_list, phase, mu_fine, g_fine, 'nearest');

figure(3); clf;

surf(mu_fine, g_fine, zeros(size(phase_interp)), phase_interp, ...
    'EdgeColor','none');
view(2);
grid off;
hold on;

cmap = [ ...
    0.95 0.90 0.25;
    0.55 0.75 0.45;
    0.90 0.45 0.45];

colormap(cmap);
caxis([1 3]);

% ===== phase boundary =====
contour(mu0_list, g_list, ratio_decision, ...
        [0.5 0.5], ...
        'k', 'LineWidth', 2);

ax = gca;
ax.FontName = 'Arial';
ax.FontSize = 8;
ax.LineWidth = 1;
ax.TickDir = 'out';
ax.Box = 'on';

xlabel('Thalamocortical input', 'FontSize', 9);
ylabel('Global coupling', 'FontSize', 9);

set(gcf, 'Units','centimeters', 'Position',[5 5 8.5 7]);

plot(0.3, 0.40, 'p', ...
    'MarkerSize', 10, ...
    'MarkerFaceColor', [0.99 0.99 0.99], ...
    'MarkerEdgeColor', [0.7 0.7 0.7], ...
    'LineWidth', 1.5);

ylim([0.3,0.5]);

set(gcf, 'Renderer', 'painters');
set(gca, 'Layer', 'top');


%% Phase diagram - LIP
rng(938193); %938197
g_list = 0.3:0.01:0.5;
mu0_list = 0.01:0.02:0.6;

trial_number = 500;
seed = randi(1e6, trial_number, 1);
c = 0.01; % difficult task

ratio_indecisive = zeros(length(g_list), length(mu0_list));
ratio_decision   = zeros(length(g_list), length(mu0_list));
ratio_violence   = zeros(length(g_list), length(mu0_list));

association_areas=[9 13 14 16 17 19:22 24:34, 36:40];

if isempty(gcp('nocreate'))
    parpool;
end

for g_index = 1:length(g_list)
    local_indecisive = zeros(1, length(mu0_list));
    local_decision   = zeros(1, length(mu0_list));
    local_violence   = zeros(1, length(mu0_list));

    for mu_index = 1:length(mu0_list)

        mu0 = mu0_list(mu_index);

        indecisive_count = 0;
        decision_count   = 0;
        violence_count   = 0;

        par = parameters(Areas,fln,sln,hierVals,g_list(g_index),nmda,gaba,myfit_parietal);
        bringparam(par);

        parfor t = 1:trial_number
            rng(seed(t));

            mu1 = mu0*(1+c);
            mu2 = mu0*(1-c);

            Iext = zeros(3,Nareas);

            Iext(1,1)=mu1; Iext(2,1)=mu2;
            Iext(1,8)=mu1; Iext(2,8)=mu2;

            lesionarea = [35];

            [rate,~,~] = trial(lesionarea,par,Iext,Nareas,Tpulse,c);

            r1_pre = rate(1,7990,association_areas);
            r2_pre = rate(2,7990,association_areas);

            if length(find(r1_pre + r2_pre > 8)) > 1
                violence_count = violence_count + 1;
                continue;
            end

            r1_end = rate(1,end,association_areas);
            r2_end = rate(2,end,association_areas);

            r_diff = abs(r1_end - r2_end);

            % ---------- indecisive ----------
            if length(find(r_diff < 5)) > 10
                indecisive_count = indecisive_count + 1;

            % ---------- decision ----------
            else
                decision_count = decision_count + 1;
            end

        end

        local_indecisive(mu_index) = indecisive_count / trial_number;
        local_decision(mu_index)   = decision_count   / trial_number;
        local_violence(mu_index)   = violence_count   / trial_number;

    end

    ratio_indecisive(g_index, :) = local_indecisive;
    ratio_decision(g_index, :)   = local_decision;
    ratio_violence(g_index, :)   = local_violence;

end

save('ind_dec_vio_lip.mat', 'ratio_indecisive', 'ratio_violence', "ratio_decision");

%% Phase diagram - visualization
g_list = 0.3:0.01:0.5;
mu0_list = 0.01:0.02:0.6;
load('ind_dec_vio_lip.mat', 'ratio_indecisive', 'ratio_violence', 'ratio_decision');
phase = zeros(size(ratio_decision));

for i = 1:size(phase,1)
    for j = 1:size(phase,2)

        [~, idx] = max([ ...
            ratio_indecisive(i,j), ...
            ratio_decision(i,j), ...
            ratio_violence(i,j) ]);

        phase(i,j) = idx; 
        % 1 = indecisive
        % 2 = decision
        % 3 = violence
    end
end

[mu_fine, g_fine] = meshgrid( ...
    linspace(min(mu0_list), max(mu0_list), 200), ...
    linspace(min(g_list), max(g_list), 200));

phase_interp = interp2(mu0_list, g_list, phase, mu_fine, g_fine, 'nearest');

figure(3); clf;

surf(mu_fine, g_fine, zeros(size(phase_interp)), phase_interp, ...
    'EdgeColor','none');
view(2);
grid off;
hold on;

cmap = [ ...
    0.95 0.90 0.25;
    0.55 0.75 0.45;
    0.90 0.45 0.45];

colormap(cmap);
caxis([1 3]);

% ===== phase boundary =====
contour(mu0_list, g_list, ratio_decision, ...
        [0.5 0.5], ...
        'k', 'LineWidth', 2);

ax = gca;
ax.FontName = 'Arial';
ax.FontSize = 8;
ax.LineWidth = 1;
ax.TickDir = 'out';
ax.Box = 'on';

xlabel('Thalamocortical input', 'FontSize', 9);
ylabel('Global coupling', 'FontSize', 9);

set(gcf, 'Units','centimeters', 'Position',[5 5 8.5 7]);

ylim([0.3,0.5]);

plot(0.3, 0.40, 'p', ...
    'MarkerSize', 10, ...
    'MarkerFaceColor', [0.99 0.99 0.99], ...
    'MarkerEdgeColor', [0.7 0.7 0.7], ...
    'LineWidth', 1.5);

%% Phase diagram - MT
rng(938193); %938197
g_list = 0.3:0.01:0.5;
mu0_list = 0.01:0.02:0.6;

trial_number = 500;
seed = randi(1e6, trial_number, 1);
c = 0.01; % difficult task

ratio_indecisive = zeros(length(g_list), length(mu0_list));
ratio_decision   = zeros(length(g_list), length(mu0_list));
ratio_violence   = zeros(length(g_list), length(mu0_list));

association_areas=[9 13 14 16 17 19:22 24:34, 36:40];

if isempty(gcp('nocreate'))
    parpool;
end

for g_index = 1:length(g_list)
    local_indecisive = zeros(1, length(mu0_list));
    local_decision   = zeros(1, length(mu0_list));
    local_violence   = zeros(1, length(mu0_list));

    for mu_index = 1:length(mu0_list)

        mu0 = mu0_list(mu_index);

        indecisive_count = 0;
        decision_count   = 0;
        violence_count   = 0;

        par = parameters(Areas,fln,sln,hierVals,g_list(g_index),nmda,gaba,myfit_parietal);
        bringparam(par);

        parfor t = 1:trial_number
            rng(seed(t));

            mu1 = mu0*(1+c);
            mu2 = mu0*(1-c);

            Iext = zeros(3,Nareas);

            Iext(1,1)=mu1; Iext(2,1)=mu2;
            Iext(1,8)=mu1; Iext(2,8)=mu2;

            lesionarea = [8];

            [rate,~,~] = trial(lesionarea,par,Iext,Nareas,Tpulse,c);

            r1_pre = rate(1,7990,association_areas);
            r2_pre = rate(2,7990,association_areas);

            if length(find(r1_pre + r2_pre > 8)) > 1
                violence_count = violence_count + 1;
                continue;
            end

            r1_end = rate(1,end,association_areas);
            r2_end = rate(2,end,association_areas);

            r_diff = abs(r1_end - r2_end);

            % ---------- indecisive ----------
            if length(find(r_diff < 5)) > 10
                indecisive_count = indecisive_count + 1;

            % ---------- decision ----------
            else
                decision_count = decision_count + 1;
            end

        end

        local_indecisive(mu_index) = indecisive_count / trial_number;
        local_decision(mu_index)   = decision_count   / trial_number;
        local_violence(mu_index)   = violence_count   / trial_number;

    end

    ratio_indecisive(g_index, :) = local_indecisive;
    ratio_decision(g_index, :)   = local_decision;
    ratio_violence(g_index, :)   = local_violence;

end

save('ind_dec_vio_mt.mat', 'ratio_indecisive', 'ratio_violence', "ratio_decision");

%% Phase diagram - visualization
g_list = 0.3:0.01:0.5;
mu0_list = 0.01:0.02:0.6;
load('ind_dec_vio_mt.mat', 'ratio_indecisive', 'ratio_violence', 'ratio_decision');
phase = zeros(size(ratio_decision));

for i = 1:size(phase,1)
    for j = 1:size(phase,2)

        [~, idx] = max([ ...
            ratio_indecisive(i,j), ...
            ratio_decision(i,j), ...
            ratio_violence(i,j) ]);

        phase(i,j) = idx; 
        % 1 = indecisive
        % 2 = decision
        % 3 = violence
    end
end

[mu_fine, g_fine] = meshgrid( ...
    linspace(min(mu0_list), max(mu0_list), 200), ...
    linspace(min(g_list), max(g_list), 200));

phase_interp = interp2(mu0_list, g_list, phase, mu_fine, g_fine, 'nearest');

figure(3); clf;

surf(mu_fine, g_fine, zeros(size(phase_interp)), phase_interp, ...
    'EdgeColor','none');
view(2);
grid off;
hold on;

cmap = [ ...
    0.95 0.90 0.25;
    0.55 0.75 0.45;
    0.90 0.45 0.45];

colormap(cmap);
caxis([1 3]);

% ===== phase boundary =====
contour(mu0_list, g_list, ratio_decision, ...
        [0.5 0.5], ...
        'k', 'LineWidth', 2);

ax = gca;
ax.FontName = 'Arial';
ax.FontSize = 8;
ax.LineWidth = 1;
ax.TickDir = 'out';
ax.Box = 'on';

xlabel('Thalamocortical input', 'FontSize', 9);
ylabel('Global coupling', 'FontSize', 9);

set(gcf, 'Units','centimeters', 'Position',[5 5 8.5 7]);
ylim([0.3,0.5]);

plot(0.3, 0.40, 'p', ...
    'MarkerSize', 10, ...
    'MarkerFaceColor', [0.99 0.99 0.99], ...
    'MarkerEdgeColor', [0.7 0.7 0.7], ...
    'LineWidth', 1.5);