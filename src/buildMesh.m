function tri = buildMesh(xyz)
%BUILDMESH Delaunay triangulation of the station positions (x-y plane).
%
%   Returns an M-by-3 matrix: each row lists the station indices of one
%   triangle. Each triangle is a local region of terrain.

tri = delaunay(xyz(:, 1), xyz(:, 2));
end
