function fig = plotRiskMap(xyz, tri, risk)
%PLOTRISKMAP Final PanGuard fire-risk map (low / medium / high).

cmap = [0 0.75 0; 1 0.5 0; 1 0 0];           % green, orange, red
fig = drawTriangleMap(xyz, tri, risk, cmap, ...
    {'Low risk', 'Medium risk', 'High danger'}, ...
    'PanGuard fire-risk map', 'PanGuard risk level');
end
