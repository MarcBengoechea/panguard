function xyz = toLocalKm(nodes)
%TOLOCALKM Convert [lon lat elevation_m] to local Cartesian [x y z] in km.
%
%   Uses an equirectangular approximation around the mean position, which is
%   accurate enough for areas of a few tens of km. Working in km keeps
%   triangle shapes and areas physically meaningful (a degree of longitude
%   is shorter than a degree of latitude).

lon0 = mean(nodes(:, 1));
lat0 = mean(nodes(:, 2));
kmPerDegLat = 110.574;
kmPerDegLon = 111.320 * cosd(lat0);

x = (nodes(:, 1) - lon0) * kmPerDegLon;
y = (nodes(:, 2) - lat0) * kmPerDegLat;
z = nodes(:, 3) / 1000;
xyz = [x, y, z];
end
