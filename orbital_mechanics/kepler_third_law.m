function T = kepler_third_law(a, mu)
% KEPLER_THIRD_LAW  Orbital period, T = 2 pi sqrt(a^3 / mu)
%   a   semi-major axis (m)
%   mu  G * M of the central body (m^3/s^2)

if a <= 0 || mu <= 0
    error('a and mu have to be greater than zero.');
end
T = 2 * pi * sqrt(a^3 / mu);
end
