function figs = plotVariableMaps(xyz, tri, levels, cfg, outDir)
%PLOTVARIABLEMAPS One risk map per monitored variable.
%   Optional outDir: folder where variable_1.png ... variable_6.png are saved.

cmap = [0 0.75 0; 1 0.85 0; 1 0 0];          % green, yellow, red
figs = gobjects(1, size(levels, 2));
for k = 1:size(levels, 2)
    outFile = '';
    if nargin >= 5 && ~isempty(outDir)
        outFile = fullfile(outDir, sprintf('variable_%d.png', k));
    end
    figs(k) = drawTriangleMap(xyz, tri, levels(:, k), cmap, ...
        {'No risk', 'Caution', 'Danger'}, ...
        sprintf('Risk level: %s', cfg.varNames{k}), 'Variable risk level', outFile);
end
end
