%% PanGuard: wildfire risk simulation on a mesh of monitoring stations
%  Runs the full pipeline on SYNTHETIC data (random, not real field data):
%    stations -> Delaunay mesh -> interpolation -> variable levels -> risk map
%
%  Usage: run this script from the repository root.

clear; clc; close all;
addpath('src');
rng(42);                                % reproducible results

N = 100;                                % number of stations
saveFigures = true;                     % export PNGs to docs/img

cfg = defaultConfig();

% 1. Sensor network and measurements
[nodes, values] = generateSyntheticData(N);
xyz = toLocalKm(nodes);

% 2. Mesh and interpolation (value at the centroid of each triangle)
tri = buildMesh(xyz);
[triValues, ~] = interpolateOnTriangles(xyz, tri, values);

% 3. Variable levels and fire-risk category
levels = classifyVariableLevels(triValues, cfg);
risk   = assessFireRisk(levels);

% 4. Summary
fprintf('\nPanGuard simulation (%d stations, synthetic data)\n', N);
summarizeRisk(xyz, tri, risk);

% 5. Zones that need immediate intervention (high risk)
lonlat = (nodes(tri(:,1), 1:2) + nodes(tri(:,2), 1:2) + nodes(tri(:,3), 1:2)) / 3;
hot = find(risk == 2);
fprintf('  High-risk zones needing intervention: %d\n', numel(hot));
for i = 1:min(5, numel(hot))
    fprintf('    zone %3d at lon %.4f, lat %.4f\n', hot(i), lonlat(hot(i), 1), lonlat(hot(i), 2));
end

% 6. Figures (each one is saved right after it is drawn)
if saveFigures
    outDir = 'docs/img';
    meshFile = fullfile(outDir, 'mesh.png');
    riskFile = fullfile(outDir, 'risk_map.png');
else
    outDir = ''; meshFile = ''; riskFile = '';
end
plotMesh(xyz, tri, meshFile);
plotVariableMaps(xyz, tri, levels, cfg, outDir);
plotRiskMap(xyz, tri, risk, riskFile);
