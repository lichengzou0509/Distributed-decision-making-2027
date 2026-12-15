% fln_surface.m
%
% Figure 2B of:
%   Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
%   Distributed evidence accumulation across macaque large-scale neocortical
%   networks during perceptual decision making. Journal of Neuroscience.
%
% Input : subgraphData40.mat (fln, areaList). Must be on the MATLAB path or
%         in the current folder. The cortical surface mesh (Markov et al. 2014
%         atlas on F99) is downloaded at run time from the Scalable Brain Atlas.
% Data  : FLN from Markov et al. (2014) and Froudist-Walsh et al. (2021);
%         atlas from Markov et al. (2014, Cereb Cortex) via the Scalable Brain
%         Atlas (Bakker et al., 2015, Neuroinformatics).
%
% Licheng Zou, 2027

clear; close all;

%% --- load FLN data (40-area subgraph) ---
load('subgraphData40.mat');
flnMat=fln;
Nareas = size(flnMat, 1);

%% --- normalize FLNs (row-normalized, same as before) ---
normVal = sum(flnMat, 2);
for i = 1:Nareas
    flnMat(i, :) = flnMat(i, :) / normVal(i, 1);
end

%% --- load brain surface atlas and compute per-area mesh-centroid positions ---
% Cortical surface mesh of the Markov et al. (2014) atlas registered to F99
% space, from the Scalable Brain Atlas (MERetal14_on_F99). This file is not
% distributed with this repository. It contains three variables:
%   vertices : [Nv x 3] double, vertex coordinates in F99 space (mm)
%   faces    : [Nf x 3] integer, vertex indices of each triangle
%              (0- or 1-based; converted to 1-based below)
%   labels   : [Nf x 1] integer, atlas label of each triangle; label k
%              corresponds to areaNames(k) defined below
S = load('scalablebrainatlasdata.mat');

V = S.vertices;
F = S.faces;
L = S.labels;

if min(F(:)) == 0
    F = F + 1;
end

triC = (V(F(:,1),:) + V(F(:,2),:) + V(F(:,3),:)) / 3;

areaNames = [
"[-]"
"[?]"
"TEav"
"TEad"
"PERI"
"TEam-a"
"POLE"
"TEpv"
"ENTO"
"STPr"
"TH-TF"
"TEpd"
"MW"
"IPa"
"SUB"
"PBr"
"PGa"
"TEam-p"
"Pi"
"V4"
"TEO"
"INS"
"MB"
"LB"
"V2"
"V3"
"STPi"
"V1"
"Core"
"FST"
"PIR"
"OPAI"
"OPRO"
"PBc"
"ProSt"
"MT"
"25"
"TEOm"
"12"
"Gu"
"PRoM"
"23"
"SII"
"14"
"2"
"13"
"3"
"24a"
"MST"
"STPc"
"F5"
"10"
"11"
"V6"
"V4t"
"44"
"32"
"V3A"
"V6A"
"45A"
"PIP"
"29-30"
"F1"
"45B"
"PO"
"46v"
"7op"
"TPt"
"7B"
"F4"
"8L"
"46d"
"31"
"8m"
"9/46v"
"8r"
"24c"
"7m"
"24b"
"VIP"
"9"
"MIP"
"9/46d"
"LIP"
"AIP"
"7A"
"24d"
"5"
"8B"
"DP"
"1"
"F6"
"F2"
"F3"
"F7"
];

uLabels = unique(L, 'sorted');
uLabels = uLabels(uLabels >= 1 & uLabels <= numel(areaNames));
nodeNames = areaNames(uLabels);

nAtlasAreas = numel(uLabels);
atlasPos = zeros(nAtlasAreas, 3);
for k = 1:nAtlasAreas
    atlasPos(k,:) = mean(triC(L == uLabels(k), :), 1);
end

%% --- match each of the 40 FLN areas to its atlas mesh-centroid position ---
crds = nan(Nareas, 3);
missing = {};
for i = 1:Nareas
    name = areaList{i};
    idx = find(strcmp(nodeNames, name));
    if isempty(idx)
        missing{end+1} = name; %#ok<AGROW>
    else
        crds(i, :) = atlasPos(idx(1), :);
    end
end

if ~isempty(missing)
    warning('The following %d area(s) in areaList were not found in the atlas node names:', numel(missing));
    disp(missing');
end

valid = ~any(isnan(crds), 2);

%% --- figure: brain surface (background) + FLN connections + nodes + labels ---
% Reduce mesh complexity to avoid WebGL error 1282
[Fr, Vr] = reducepatch(F, V, 0.1);

figure('Color', 'w');
hold on

% patch('Faces', Fr, ...
%       'Vertices', Vr, ...
%       'FaceColor', [0.85 0.75 0.65], ...
%       'EdgeColor', 'none', ...
%       'FaceAlpha', 0.2);

%% --- draw FLN connections above threshold ---
symmConns = (flnMat + flnMat') / 2;
thresh = 5e-3;
lnWt = @(x) log10(x / thresh) / log10(1 / thresh);

for i = 1:Nareas
    for j = 1:(i - 1)
        if ~valid(i) || ~valid(j)
            continue
        end
        if symmConns(i, j) > thresh
            lineToPlot = [crds(i, :); crds(j, :)];
            plot3(lineToPlot(:,1), lineToPlot(:,2), lineToPlot(:,3), ...
                  'LineWidth', max(0.3, 1.2 * lnWt(symmConns(i, j))), ...
                  'Color', [1 0 0]);
        end
    end
end

%% --- nodes ---
scatter3(crds(valid,1), crds(valid,2), crds(valid,3), 72, 'k', 'filled');

%% --- labels (same style as the atlas script) ---
validIdx = find(valid);
for k = 1:numel(validIdx)
    idx = validIdx(k);
    text(crds(idx,1), crds(idx,2), crds(idx,3), " " + string(areaList{idx}), ...
         'FontSize', 16);
end

axis equal off
view([90 0])
rotate3d on
view([-90 0])
camzoom(1.6)