Code for: Zou L, Palomero-Gallagher N, Zhou D, Li S, Mejias JF (2027).
Distributed evidence accumulation across macaque large-scale neocortical
networks during perceptual decision making. Journal of Neuroscience.

## Requirements
- MATLAB
- Curve Fitting Toolbox
- Parallel Computing Toolbox

## How to run
- Add the main folder (NMDA_GABA) to the MATLAB path, then run each script
  from inside its own folder (cd into that folder first).
- Several folders contain their own versions of parameters.m / trial.m;
  running from inside the folder ensures the correct version is used.
  Do not use addpath(genpath(...)).

# Fig 1 and Fig S1
## Figure generation (folder 'Data_visualization')
- 1B: run 3Ddata.m (calls brain3d_fig1.m; downloads the cortical mesh from scalablebrainatlas.incf.org, internet required)
- 1C and S1A: run color_receptor.m
- 1D: run color_spine.m
- S1B-E: run area_schematic.m (requires parameters.m and bringparam.m from the main folder)

# Fig 2
## Figure generation (folder 'Data_visualization')
- 2B: run fln_surface.m

# Fig 3
- 3A-B: run mainsim.m in the main folder
- 3D: in folder 'Psychometric curve', run mainsim.m, then plot_psychometric.m
- 3E: in folder 'Chronometric curve', run mainsim.m, then plot_chronometric.m

# Fig 4
- 4A-E: run mainsim.m in 'Psychometric curve' with lesionarea = 0, 8 (MT) and 35 (LIP)
- 4F-H: phase diagrams, mainsim.m in 'Psychometric curve/Single area lesioning'

# Fig 6 and Fig S8
- Run `FF_removal/mainsim.m` section by section.
  - Sections "Visual" to "Visual+LIP+TEpd+STPc": firing rates with only selected long-range E-E connections retained (Fig. S8).
  - "Firing rate trajectory" and "Bar plot": Fig. 6B.
  - "Shuffling study": structural vs. random networks (Fig. 6C).

# Fig 7
- 7C-D: in folder 'Lesioning effect', run mainsim.m (generates fig6.mat), then plot_matrix.m
- 7F: then run plot_correlation.m
- 7B and 7E can be obtained with the same scripts (7B: to_plot = [8 35]; 7E: psychometric curve with each area lesioned).

# Fig 8
- 8D: in folder 'Temporal gating - onset fixed', run mainsim.m
  - left panel: sections G=0.38/0.40/0.42, then plot_curve.m
  - right panel: sections "Phase diagram" and "Visualize"
- 8E: in folder 'Temporal gating - duration fixed', same structure as 8D


If you've encountered any question, please feel free to contact me via lichengzou0509@gmail.com

Note: 0.4 corrected into 0.1 about FEF
Note: noise 0.01 rather than 0.0125
Note: 'method': to the V1 and MT excitatory populations
Note: average bifurcation onset across association areas when coherence is high (=100%)
Note: calculation of winning rate -- thre_=maximum-(maximum-winning_rate)/3
Note: a random-number generator correction in 8D-E phase diagram
Results 第 709–718 行里 D 和 E 写反了；
图注里刺激强度写的是 0.1 nA，应为 0.3 nA。