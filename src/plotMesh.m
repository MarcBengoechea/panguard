function fig = plotMesh(xyz, tri)
%PLOTMESH Station network and its Delaunay triangulation over the terrain.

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
end
