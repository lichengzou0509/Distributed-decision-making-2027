% color_receptor.m
%
% Figure 1C and Figure S1 of:
%   Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
%   Distributed evidence accumulation across macaque large-scale neocortical
%   networks during perceptual decision making. Journal of Neuroscience.
%
% Input : subgraphData40.mat (hierVals, nmda, gaba, areaList, and the lobe
%         index vectors Occipital, Temporal, Parietal, Frontal, Prefrontal,
%         Limbic). Must be on the MATLAB path or in the current folder.
% Data  : receptor densities from Froudist-Walsh et al. (2023, Nat Neurosci);
%         hierarchy values from Markov et al. (2014, J Comp Neurol) and
%         Chaudhuri et al. (2015, Neuron).
%
% Licheng Zou, 2027

close all;
load('subgraphData40.mat');

nmda_excitation = hierVals;

figure(2); clf;
a = 16;

% ===== Occipital =====
nmda_occ = nmda(Occipital);
hier_occ = nmda_excitation(Occipital);
idx = nmda_occ < 0;
nmda_occ(idx)=[]; hier_occ(idx)=[]; name_occ = areaList(Occipital); name_occ(idx)=[];
scatter(hier_occ, nmda_occ, a, [0.63 0.40 0.83], 'filled'); hold on

% ===== Temporal =====
nmda_temp = nmda(Temporal);
hier_temp = nmda_excitation(Temporal);
idx = nmda_temp < 0;
nmda_temp(idx)=[]; hier_temp(idx)=[]; name_temp = areaList(Temporal); name_temp(idx)=[];
scatter(hier_temp, nmda_temp, a, [0.86 0.86 0.86], 'filled'); hold on

% ===== Parietal =====
nmda_parie = nmda(Parietal);
hier_parie = nmda_excitation(Parietal);
idx = nmda_parie < 0;
nmda_parie(idx)=[]; hier_parie(idx)=[]; name_parie = areaList(Parietal); name_parie(idx)=[];
scatter(hier_parie, nmda_parie, a, [0.70 0.13 0.13], 'filled'); hold on

% ===== Frontal =====
nmda_front = nmda(Frontal);
hier_front = nmda_excitation(Frontal);
idx = nmda_front < 0;
nmda_front(idx)=[]; hier_front(idx)=[]; name_front = areaList(Frontal); name_front(idx)=[];
scatter(hier_front, nmda_front, a, [0.92 0.56 0.33], 'filled'); hold on

% ===== Prefrontal =====
nmda_prefront = nmda(Prefrontal);
hier_prefront = nmda_excitation(Prefrontal);
idx = nmda_prefront < 0;
nmda_prefront(idx)=[]; hier_prefront(idx)=[]; name_prefront = areaList(Prefrontal); name_prefront(idx)=[];
scatter(hier_prefront, nmda_prefront, a, [0.19 0.50 0.08], 'filled'); hold on

% ===== Limbic =====
nmda_limb = nmda(Limbic);
hier_limb = nmda_excitation(Limbic);
idx = nmda_limb < 0;
nmda_limb(idx)=[]; hier_limb(idx)=[]; name_limb = areaList(Limbic); name_limb(idx)=[];
scatter(hier_limb, nmda_limb, a, [0.10 0.10 0.44], 'filled'); hold on

% ===== legend =====
hleg = legend('Occipital','Temporal','Parietal','Frontal','Prefrontal','Limbic','Location','best');
set(hleg,'FontSize',7,'box','off');

% ===== text =====
b = 0.005;
text(hier_occ+b, nmda_occ+b, name_occ,'FontSize',6)
text(hier_temp+b, nmda_temp+b, name_temp,'FontSize',6)
text(hier_parie+b, nmda_parie+b, name_parie,'FontSize',6)
text(hier_front+b, nmda_front+b, name_front,'FontSize',6)
text(hier_prefront+b, nmda_prefront+b, name_prefront,'FontSize',6)
text(hier_limb+b, nmda_limb+b, name_limb,'FontSize',6)

% ===== statistics =====
[Rmat, Pmat] = corrcoef(hierVals, nmda);
str = {sprintf('R=%.3f', Rmat(1,2)), sprintf('P=%.4g', Pmat(1,2))};
text(0.2, 0.3, str,'Color','black','FontSize',7);

% ===== axis =====
xlim([0,1.05]);

ylim([min(nmda(:))*0.9, max(nmda(:))*1.05]);

set(gca, 'FontSize', 8)

xlabel('Hierarchy value')
ylabel('NMDA receptor density (fmol/neuron)')

set(gcf, 'Units','centimeters', 'Position',[5 5 8.5 7]);

%% nmda vs gaba
figure(3); clf;
scatter(nmda,gaba,'filled')
set(gcf, 'Units','centimeters', 'Position',[5 5 8.5 7]);
xlim([0.1,0.55]);
xlabel('NMDA receptor density (fmol/neuron)')
ylabel('GABA receptor density (fmol/neuron)')