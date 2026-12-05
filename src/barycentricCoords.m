function [alphas, isInside] = barycentricCoords(vertices, point)
%BARYCENTRICCOORDS Barycentric coordinates of a point in a triangle.
%
%   vertices : 3-by-2 matrix [x y], one row per vertex
%   point    : 1-by-2 vector [x y]
%   alphas   : 1-by-3 weights such that point = alphas * vertices
%   isInside : true if the point lies inside (or on the edge of) the triangle

A = [ones(3, 1), vertices];           % each row is [1 x_i y_i]
alphas = [1, point(:).'] / A;         % solves alphas * A = [1 x y]
isInside = all(alphas >= -1e-12);
end
