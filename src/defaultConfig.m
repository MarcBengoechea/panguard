function cfg = defaultConfig()
%DEFAULTCONFIG Variable definitions and risk thresholds used by PanGuard.
%
%   Variable order used everywhere in the project:
%     1 Temperature (degC)      4 Precipitation (mm)
%     2 Relative humidity (%)   5 Soil moisture (%)
%     3 Wind speed (km/h)       6 CO concentration (ppm)
%
%   Each variable has two thresholds, [caution danger]:
%     direction = +1 : risk rises with the value (value > threshold)
%     direction = -1 : risk rises as the value drops (value < threshold)
%   Level 0 = no risk, 1 = caution, 2 = danger.

cfg.varNames = {'Temperature', 'Relative humidity', 'Wind speed', ...
                'Precipitation', 'Soil moisture', 'CO concentration'};
cfg.varUnits = {'degC', '%', 'km/h', 'mm', '%', 'ppm'};

cfg.direction  = [ +1  -1  +1  -1  -1  +1 ];
cfg.thresholds = [ 20  30;    % temperature: >20 caution, >30 danger
                   40  30;    % humidity:    <40 caution, <30 danger
                   10  30;    % wind:        >10 caution, >30 danger
                    5 0.1;    % precipitation: <5 caution, <0.1 danger (no measurable rain)
                   30  20;    % soil moisture: <30 caution, <20 danger
                    5  10 ];  % CO:          >5 caution, >10 danger
end
