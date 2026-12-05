%% PanGuard: wildfire risk simulation on a mesh of monitoring stations
%  Runs the full pipeline on SYNTHETIC data (random, not real field data):
%    stations -> Delaunay mesh -> interpolation -> variable levels -> risk map
%
%  Usage: run this script from the repository root.

clear; clc; close all;
addpath('src');
rng(42);                                % reproducible results

N          = 100;                       % number of stations
scenarios  = {'mild', 'extreme'};       % 'mild' = typical day, 'extreme' = hot/dry/windy
plotScenario = 'extreme';               % scenario whose maps are drawn
saveFigures  = true;                    % export PNGs to docs/img

cfg = defaultConfig();

for s = 1:numel(scenarios)
    scenario = scenarios{s};
    fprintf('\n=== Scenario: %s ===\n', scenario);

    % 1. Sensor network and measurements
    [nodes, values] = generateSyntheticData(N, scenario);
    xyz = toLocalKm(nodes);

    % 2. Mesh and interpolation (value at the centroid of each triangle)
    tri = buildMesh(xyz);
    [triValues, ~] = interpolateOnTriangles(xyz, tri, values);

    % 3. Variable levels and fire-risk category
    levels = classifyVariableLevels(triValues, cfg);
    risk   = assessFireRisk(levels);

    % 4. Summary
    summarizeRisk(xyz, tri, risk);

    % 5. Zones that need immediate intervention (high risk)
    lonlat = (nodes(tri(:,1), 1:2) + nodes(tri(:,2), 1:2) + nodes(tri(:,3), 1:2)) / 3;
    hot = find(risk == 2);
    fprintf('  High-risk zones needing intervention: %d\n', numel(hot));
    for i = 1:min(5, numel(hot))
        fprintf('    zone %3d at lon %.4f, lat %.4f\n', hot(i), lonlat(hot(i), 1), lonlat(hot(i), 2));
    end

    % 6. Figures
    if strcmp(scenario, plotScenario)
        figMesh = plotMesh(xyz, tri);
        figVars = plotVariableMaps(xyz, tri, levels, cfg);
        figRisk = plotRiskMap(xyz, tri, risk);
        if saveFigures
            if ~exist('docs/img', 'dir'), mkdir('docs/img'); end
            exportgraphics(figMesh, 'docs/img/mesh.png', 'Resolution', 200);
            exportgraphics(figRisk, 'docs/img/risk_map.png', 'Resolution', 200);
            for k = 1:numel(figVars)
                exportgraphics(figVars(k), sprintf('docs/img/variable_%d.png', k), 'Resolution', 200);
            end
        end
    end
end
