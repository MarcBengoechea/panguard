function summary = summarizeRisk(xyz, tri, risk)
%SUMMARIZERISK Area and triangle count per risk level, printed as a table.
%
%   summary.areaKm2   : 1-by-3 area [low medium high] in km^2
%   summary.sharePct  : 1-by-3 share of the monitored area (%)
%   summary.nTriangles: 1-by-3 number of triangles per level

p1 = xyz(tri(:, 1), 1:2);
p2 = xyz(tri(:, 2), 1:2);
p3 = xyz(tri(:, 3), 1:2);
areas = 0.5 * abs((p2(:,1) - p1(:,1)) .* (p3(:,2) - p1(:,2)) ...
                - (p3(:,1) - p1(:,1)) .* (p2(:,2) - p1(:,2)));
total = sum(areas);

labels = {'Low', 'Medium', 'High'};
summary.areaKm2 = zeros(1, 3);
summary.nTriangles = zeros(1, 3);
for r = 0:2
    summary.areaKm2(r + 1) = sum(areas(risk == r));
    summary.nTriangles(r + 1) = sum(risk == r);
end
summary.sharePct = 100 * summary.areaKm2 / total;

fprintf('  Monitored area: %.1f km^2 (%d triangles)\n', total, size(tri, 1));
for r = 1:3
    fprintf('  %-7s %6.1f km^2  %5.1f %%  %3d triangles\n', labels{r}, ...
            summary.areaKm2(r), summary.sharePct(r), summary.nTriangles(r));
end
end
