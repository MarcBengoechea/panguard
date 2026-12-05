function [nodes, values] = generateSyntheticData(N, scenario)
%GENERATESYNTHETICDATA Synthetic sensor network used to demo the simulation.
%
%   [nodes, values] = generateSyntheticData(N, scenario)
%
%   N        number of stations
%   scenario 'mild' (typical day) or 'extreme' (hot, dry, windy day)
%
%   nodes  : N-by-3  [longitude (deg), latitude (deg), elevation (m)]
%   values : N-by-6  [temperature, humidity, wind, precipitation,
%                     soil moisture, CO]  (see defaultConfig)
%
%   The data is random: it is NOT real field data. Call rng(seed) before
%   this function to make the results reproducible.

if nargin < 2, scenario = 'mild'; end

lon  = 2.0  + 0.1 * rand(N, 1);
lat  = 41.4 + 0.1 * rand(N, 1);
elev = 100  + 500 * rand(N, 1);
lapse = -6.5 * elev / 1000;          % temperature falls ~6.5 degC per km

switch lower(scenario)
    case 'mild'
        temp = 22 + 12 * rand(N, 1) + lapse;
        hum  = 28 + 40 * rand(N, 1);
        wind = 32 * rand(N, 1);
        rain = 6 * rand(N, 1) .* (rand(N, 1) > 0.4);
        soil = 22 + 35 * rand(N, 1);
        co   = 7 * rand(N, 1);
    case 'extreme'
        temp = 26 + 14 * rand(N, 1) + lapse;
        hum  = 12 + 40 * rand(N, 1);
        wind = 5 + 40 * rand(N, 1);
        rain = 4 * rand(N, 1) .* (rand(N, 1) > 0.6);
        soil = 10 + 30 * rand(N, 1);
        co   = 12 * rand(N, 1);
    otherwise
        error('Unknown scenario "%s". Use "mild" or "extreme".', scenario);
end

nodes  = [lon, lat, elev];
values = [temp, hum, wind, rain, soil, co];
end
