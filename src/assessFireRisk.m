function risk = assessFireRisk(levels)
%ASSESSFIRERISK Rule-based fire risk category for each triangle.
%
%   risk = assessFireRisk(levels), with levels from classifyVariableLevels.
%
%   Rules (interpretable by design, no numerical probability):
%     High (2)   : CO at danger level, OR 3+ variables at danger level,
%                  OR temperature, humidity and wind all at danger level
%                  (30-30-30 rule).
%     Medium (1) : exactly 2 variables at danger level.
%     Low (0)    : otherwise.
%
%   Note: with the default thresholds the 30-30-30 rule is already covered
%   by the "3+ variables" rule. It is kept explicit so the rule still holds
%   if thresholds are changed.

nHigh = sum(levels == 2, 2);
coHigh  = levels(:, 6) == 2;
manyHigh = nHigh >= 3;
combo   = all(levels(:, 1:3) == 2, 2);      % temperature, humidity, wind

risk = zeros(size(levels, 1), 1);
risk(nHigh == 2) = 1;
risk(coHigh | manyHigh | combo) = 2;
end
