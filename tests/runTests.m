%% Basic tests for PanGuard (run from the repository root)
addpath('src');
cfg = defaultConfig();

% 1. Barycentric coordinates of a centroid are (1/3, 1/3, 1/3)
verts = [0 0; 4 0; 1 3];
alphas = barycentricCoords(verts, mean(verts, 1));
assert(all(abs(alphas - 1/3) < 1e-12), 'Centroid weights should be 1/3');

% 2. Interpolation at the centroid equals the mean of the vertex values
rng(1);
[nodes, values] = generateSyntheticData(30, 'mild');
xyz = toLocalKm(nodes);
tri = buildMesh(xyz);
triValues = interpolateOnTriangles(xyz, tri, values);
expected = (values(tri(:,1), :) + values(tri(:,2), :) + values(tri(:,3), :)) / 3;
assert(max(abs(triValues(:) - expected(:))) < 1e-9, 'Interpolation != vertex mean');

% 3. Variable levels (hand-checked)
lv = classifyVariableLevels([35 25 40 0 15 12], cfg);
assert(isequal(lv, [2 2 2 2 2 2]));
lv = classifyVariableLevels([25 35 20 8 25 3], cfg);
assert(isequal(lv, [1 1 1 0 1 0]));

% 4. Fire-risk rules
assert(assessFireRisk([0 0 0 0 0 0]) == 0);
assert(assessFireRisk([2 0 0 0 0 0]) == 0);   % one variable at danger -> low
assert(assessFireRisk([2 2 0 0 0 0]) == 1);   % two variables -> medium
assert(assessFireRisk([2 2 2 0 0 0]) == 2);   % three variables -> high
assert(assessFireRisk([0 0 0 0 0 2]) == 2);   % CO at danger -> high

% 5. Reproducibility
rng(7); a = generateSyntheticData(10, 'extreme');
rng(7); b = generateSyntheticData(10, 'extreme');
assert(isequal(a, b));

disp('All tests passed.');
