function figs = plotVariableMaps(xyz, tri, levels, cfg)
%PLOTVARIABLEMAPS One risk map per monitored variable.

cmap = [0 0.75 0; 1 0.85 0; 1 0 0];          % green, yellow, red
figs = gobjects(1, size(levels, 2));
for k = 1:size(levels, 2)
    figs(k) = drawTriangleMap(xyz, tri, levels(:, k), cmap, ...
        {'No risk', 'Caution', 'Danger'}, ...
        sprintf('Risk level: %s', cfg.varNames{k}), 'Variable risk level');
end
end
