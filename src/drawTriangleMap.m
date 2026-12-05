function fig = drawTriangleMap(xyz, tri, level, cmap, tickLabels, titleStr, cbLabel, outFile)
%DRAWTRIANGLEMAP 3D terrain mesh with one colour per triangle (levels 0-2).
%   Optional outFile: path of a PNG to save right after drawing.

fig = figure('Name', titleStr);
patch('Faces', tri, 'Vertices', xyz, 'FaceVertexCData', level(:), ...
      'FaceColor', 'flat', 'EdgeColor', 'k', 'LineWidth', 0.5);
colormap(cmap);
caxis([0 2]);
cb = colorbar;
cb.Ticks = [0 1 2];
cb.TickLabels = tickLabels;
cb.Label.String = cbLabel;
xlabel('East-West (km)');
ylabel('North-South (km)');
zlabel('Elevation (km)');
title(titleStr);
axis equal;
view(3);
grid on;
if nargin >= 8, saveFigure(fig, outFile); end
end
