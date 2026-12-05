function fig = plotMesh(xyz, tri, outFile)
%PLOTMESH Station network and its Delaunay triangulation over the terrain.
%   Optional outFile: path of a PNG to save right after drawing.

fig = figure('Name', 'Station network');
trisurf(tri, xyz(:,1), xyz(:,2), xyz(:,3), ...
        'FaceColor', 'cyan', 'FaceAlpha', 0.3, 'EdgeColor', 'k');
hold on;
plot3(xyz(:,1), xyz(:,2), xyz(:,3), 'k.', 'MarkerSize', 12);
xlabel('East-West (km)');
ylabel('North-South (km)');
zlabel('Elevation (km)');
title('Station network (Delaunay mesh)');
axis equal;
view(3);
grid on;
hold off;
if nargin >= 3, saveFigure(fig, outFile); end
end
