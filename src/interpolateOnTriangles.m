function [triValues, centroids] = interpolateOnTriangles(xyz, tri, values)
%INTERPOLATEONTRIANGLES Estimate each variable at the centroid of every triangle.
%
%   The value at the centroid is a barycentric interpolation of the three
%   station readings. Since the barycentric coordinates of a centroid are
%   always (1/3, 1/3, 1/3), this is equivalent to the mean of the three
%   vertex values (see tests/runTests.m).
%
%   triValues : M-by-nVar interpolated values, one row per triangle
%   centroids : M-by-3 [x y z] of each triangle centroid

nTri = size(tri, 1);
nVar = size(values, 2);
triValues = zeros(nTri, nVar);
centroids = zeros(nTri, 3);

for t = 1:nTri
    idx = tri(t, :);
    verts = xyz(idx, 1:2);
    c = mean(verts, 1);
    [alphas, isInside] = barycentricCoords(verts, c);
    if ~isInside
        warning('Centroid outside triangle %d (degenerate triangle?).', t);
    end
    triValues(t, :) = alphas * values(idx, :);
    centroids(t, :) = mean(xyz(idx, :), 1);
end
end
