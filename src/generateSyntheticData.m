function [nodes, values] = generateSyntheticData(N)
%GENERATESYNTHETICDATA Random sensor network used to demo the simulation.
%
%   [nodes, values] = generateSyntheticData(N)
%
%   N stations are placed at random in a 0.1 x 0.1 degree box (near
%   Barcelona). Measurement ranges are wide enough to exercise every risk
%   rule. The data is random: it is NOT real field data. Call rng(seed)
%   before this function to make the results reproducible.
%
%   nodes  : N-by-3  [longitude (deg), latitude (deg), elevation (m)]
%   values : N-by-6  [temperature, humidity, wind, precipitation,
%                     soil moisture, CO]  (see defaultConfig)

lon  = 2.0  + 0.1 * rand(N, 1);
lat  = 41.4 + 0.1 * rand(N, 1);
elev = 100  + 500 * rand(N, 1);

temp = 18 + 22 * rand(N, 1) - 6.5 * elev / 1000;   % falls ~6.5 degC per km
hum  = 15 + 50 * rand(N, 1);
wind = 45 * rand(N, 1);
rain = 8 * rand(N, 1) .* (rand(N, 1) > 0.5);       % about half the stations: no rain
soil = 10 + 45 * rand(N, 1);
co   = 12 * rand(N, 1);

nodes  = [lon, lat, elev];
values = [temp, hum, wind, rain, soil, co];
end
