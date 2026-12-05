function levels = classifyVariableLevels(values, cfg)
%CLASSIFYVARIABLELEVELS Convert measurements into risk levels per variable.
%
%   levels(i,k) is 0 (no risk), 1 (caution) or 2 (danger) for variable k in
%   row i. Thresholds and directions come from defaultConfig.

levels = zeros(size(values));
for k = 1:size(values, 2)
    caution = cfg.thresholds(k, 1);
    danger  = cfg.thresholds(k, 2);
    v = values(:, k);
    if cfg.direction(k) > 0
        levels(:, k) = (v > caution) + (v > danger);
    else
        levels(:, k) = (v < caution) + (v < danger);
    end
end
end
