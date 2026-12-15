% brain3d_fig1(rate, web, title)
% Paints the 40 model areas on the F99 macaque surface (Scalable Brain Atlas).
% rate  : 1x40 values ordered as areaList; NaN or negative = no data (gray)
% web   : 1 = download mesh from scalablebrainatlas.incf.org, 0 = load scalablebrainatlasdata.mat
% title : text shown above the colorbar

function []=brain3d_fig1(rate,web,title)

if web==1

    options = weboptions('ContentReader', @importdata);
    vertices = webread('https://scalablebrainatlas.incf.org//templates/MERetal14_on_F99/meshes/wholebrain_vertices.csv',options);

    faces = webread('https://scalablebrainatlas.incf.org//templates/MERetal14_on_F99/meshes/wholebrain_faces.csv',options);
    faces = round(faces) + 1; % Matlab design flaw: arrays have offset one
    faces=faces([1:end-1],:); %take out the last line, it has NANs and it's extra anyway

    labels = webread('https://scalablebrainatlas.incf.org//templates/MERetal14_on_F99/meshdata/wholebrain_labels.csv',options);
    labels = round(labels) + 1; % Matlab design flaw: arrays have offset one

    %just in case you can't access the data temporarily, here it is:
    %save 'scalablebrainatlasdata.mat' vertices faces labels
    
elseif web==0
    load 'scalablebrainatlasdata.mat'
end

%default color
colors=3*zeros(length(labels),1);

%Converter is to go from our labeling to SBA labeling. 
%Example: V1 is 1st in our labeling, but 28th in SBA labeling.
converter=[28 25 20 91 47 54 90 36 74 71 45 88 70 63 21 50 52 86 94 51 75 72 78 16....
     81 83 12 57 37 27 93 69 60 95 84 89 10 41 77 33];

cmap = hot(256);

myColors = [
    0.91 0.41 0.17;
    0.2, 0.8, 0.8;
    0.80 0.47 0.74;
    0.95 0.85 0.25;
    0.70 0.70 0.70
];

valid_idx = ~isnan(rate);
rmin = min(rate(valid_idx));
rmax = max(rate(valid_idx));

%now we paint:
Nareas=40;
colors = repmat(myColors(5,:), length(labels),1); % default gray
for i = 1:Nareas
    SBAlabel = converter(i);
    facesarea = find(labels == SBAlabel);
    if rate(i) >= 0
        val = (rate(i) - rmin) / (rmax - rmin + eps);

        idx = max(1, round(val * 255) + 1);

        colors(facesarea,:) = repmat(cmap(idx,:), length(facesarea), 1);
    else
        colors(facesarea,:) = repmat(myColors(5,:), length(facesarea), 1); % gray
    end
end


figure('Color','w'); % white figure background

% Left view
subplot(1,2,1)
p = patch('Vertices',vertices,'Faces',faces,'FaceVertexCData',colors,...
          'FaceColor','flat','FaceLighting','phong','EdgeColor','none');
daspect([1 1 1]);
axis off image
lighting gouraud;
material dull;
camlight headlight;
camlight(-120,0);
camlight(-50,-20);
view(-90,0);

hold on
colormap(hot);
caxis([min(rate) max(rate)]);

% Right view
subplot(1,2,2)
p = patch('Vertices',vertices,'Faces',faces,'FaceVertexCData',colors,...
          'FaceColor','flat','FaceLighting','phong','EdgeColor','none');
daspect([1 1 1]);
axis off image
lighting gouraud;
material dull;
camlight headlight;
camlight(140,0);
view(90,0);

hold on
colormap(hot);
caxis([min(rate) max(rate)]);

h = colorbar('southoutside');
h.Position = [0.25 0.3 0.5 0.03];  
h.Ticks = [rmin rmax];
h.TickLabels = {num2str(rmin, '%.2f'), num2str(rmax, '%.2f')};
h.Box = 'off';
h.FontSize = 8;

annotation('textbox', [0.25 0.70 0.5 0.05], ...
    'String', title, ...
    'EdgeColor', 'none', ...
    'HorizontalAlignment', 'center', ...
    'FontSize', 8, ...
    'FontWeight', 'normal');
set(gcf, 'Units','centimeters', 'Position',[5 5 8.5 7]);

end
