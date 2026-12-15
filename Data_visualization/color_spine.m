% color_spine.m
%
% Figure 1D of:
%   Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
%   Distributed evidence accumulation across macaque large-scale neocortical
%   networks during perceptual decision making. Journal of Neuroscience.
%
% Input : subgraphData40.mat (hierVals, areaList, and the lobe index vectors).
%         Must be on the MATLAB path or in the current folder.
% Data  : pyramidal spine counts from Elston (2007) and Elston et al. (2011);
%         hierarchy values from Markov et al. (2014) and Chaudhuri et al. (2015).
%
% Licheng Zou, 2027

close all;
load('subgraphData40.mat');

figure;
a=20;b=0.01;

% Spine counts per pyramidal neuron, ordered as areaList; -10 = no data.
% Same values as in parameters.m (the model additionally excludes LIP).
spinec=[643 1201 2429 2100 3000 -10 -10 2077 3200 3200 -10 4812 -10 -10 4812 8337 6488 ...
    2572 -10 -10 7800 6600 2294 -10 7800 7800 7260 7800 7000 8337 -10 6841 6500 ...
    -10 2316 -10 8337 -10 6825 6488];

% age factor:
AF=ones(1,40);
AF([4 5 17 21 22 26 39 40])=AF([4 5 17 21 22 26 39 40]).*1.15; %5yo, 15% increase
AF([9 10 23])=AF([9 10 23]).*1.30; %10yo, 30% increase
spinec=spinec.*AF;

% Occipital areas
spinec_occ=spinec(Occipital);hier_occ=hierVals(Occipital);index=find(spinec_occ<0);
name_occ=areaList(Occipital);spinec_occ(index)=[];hier_occ(index)=[];name_occ(index)=[];
scatter(hier_occ,spinec_occ,a,[0.63 0.40 0.83],'filled');
hold on


% Temporal areas
spinec_temp=spinec(Temporal);hier_temp=hierVals(Temporal);index=find(spinec_temp<0);
name_temp=areaList(Temporal);spinec_temp(index)=[];hier_temp(index)=[];name_temp(index)=[];
scatter(hier_temp,spinec_temp,a,[0.86 0.86 0.86],'filled');

% Parietal areas
spinec_parie=spinec(Parietal);hier_parie=hierVals(Parietal);index=find(spinec_parie<0);
name_parie=areaList(Parietal);spinec_parie(index)=[];hier_parie(index)=[];name_parie(index)=[];
scatter(hier_parie,spinec_parie,a,[0.70 0.13 0.13],'filled');

% Frontal areas
spinec_front=spinec(Frontal);hier_front=hierVals(Frontal);index=find(spinec_front<0);
name_front=areaList(Frontal);spinec_front(index)=[];hier_front(index)=[];name_front(index)=[];
scatter(hier_front,spinec_front,a,[0.92 0.56 0.33],'filled');

% Prefrontal areas
spinec_prefront=spinec(Prefrontal);hier_prefront=hierVals(Prefrontal);index=find(spinec_prefront<0);
name_prefront=areaList(Prefrontal);spinec_prefront(index)=[];hier_prefront(index)=[];name_prefront(index)=[];
scatter(hier_prefront,spinec_prefront,a,[0.19 0.50 0.08],'filled');

% Limbic areas
spinec_limb=spinec(Limbic);hier_limb=hierVals(Limbic);index=find(spinec_limb<0);
name_limb=areaList(Limbic);spinec_limb(index)=[];hier_limb(index)=[];name_limb(index)=[];
scatter(hier_limb,spinec_limb,a,[0.10 0.10 0.44],'filled');

xlim([0,1.05]);
ylim([-100,10000]);yticks([ 2500 5000 7500 10000]);set(gca, 'FontSize', 8);

font_size=6;
text(hier_limb+b,spinec_limb+b,name_limb,'Fontsize',font_size, 'Clipping', 'on');
text(hier_prefront+b,spinec_prefront+b,name_prefront,'Fontsize',font_size, 'Clipping', 'on');
text(hier_front+b,spinec_front+b,name_front,'Fontsize',font_size, 'Clipping', 'on');
text(hier_parie+b,spinec_parie+b,name_parie,'Fontsize',font_size, 'Clipping', 'on');
text(hier_temp+b,spinec_temp+b,name_temp,'Fontsize',font_size, 'Clipping', 'on');
text(hier_occ-5*b,spinec_occ+b,name_occ,'Fontsize',font_size,'HorizontalAlignment', 'left');
set(gca,'box','off');

valid = spinec > 0;
[Rmat, Pmat] = corrcoef(hierVals(valid), spinec(valid));
str = {sprintf('R=%.3f', Rmat(1,2)), sprintf('P=%.3g', Pmat(1,2))};
text(0.05,6000,str,'Color','black','FontSize',7)

xlabel('Hierarchy value');
ylabel('Spine count');

set(gcf, 'Units','centimeters', 'Position',[5 5 8.5 7]);