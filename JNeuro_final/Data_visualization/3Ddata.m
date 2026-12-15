% 3Ddata.m
%
% Figure 1B of:
%   Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
%   Distributed evidence accumulation across macaque large-scale neocortical
%   networks during perceptual decision making. Journal of Neuroscience.
%
% Requires brain3d_fig1.m from this folder (not the one in the root folder).
%
% Licheng Zou, 2027

%% hier
close all;
load('subgraphData40.mat');

brain3d_fig1(hierVals,1,'Hierarchy value');

%% NMDA
close all;
brain3d_fig1(nmda,1,'NMDA');

%% GABA
close all;
brain3d_fig1(gaba,1,'GABA_A');

%% spine
close all;
spinec=[643 1201 2429 2100 3000 nan nan 2077 3200 3200 nan 4812 nan nan 4812 8337 6488 ...
    2572 nan nan 7800 6600 2294 nan 7800 7800 7260 7800 7000 8337 nan 6841 6500 ...
    nan 2316 nan 8337 nan 6825 6488];

%age factor:
AF=ones(1,40);
AF([4 5 17 21 22 26 39 40])=AF([4 5 17 21 22 26 39 40]).*1.15; %5yo, 15% increase
AF([9 10 23])=AF([9 10 23]).*1.30; %10yo, 30% increase
spinec=spinec.*AF;

brain3d_fig1(spinec,1,'Pyramidal spine counts');