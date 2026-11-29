function [T, P, rho] = standard_atmosphere(h)
% STANDARD_ATMOSPHERE  Temperature, pressure and density of the 1976
% standard atmosphere, from sea level up to 20 km.
%   [T, P, rho] = standard_atmosphere(h)   h in meters
%   T in K, P in Pa, rho in kg/m^3
%
% Two layers:
%   0 to 11 km:   temperature drops 6.5 K per km (troposphere)
%   11 to 20 km:  temperature stays at 216.65 K (lower stratosphere)
% Above 20 km the temperature starts rising again and this model
% would be wrong, so it stops there instead of guessing.

C = constants();
T0 = C.T0;  P0 = C.P0;  g = C.g0;  R = C.R_air;
L = 0.0065;                          % lapse rate, K/m

if h < 0 || h > 20000
    error('This model only covers 0 to 20,000 m (you entered %g m).', h);
end

% values at the top of the troposphere, used for the layer above it
T11 = T0 - L * 11000;
P11 = P0 * (T11 / T0)^(g / (R * L));

if h <= 11000
    T = T0 - L * h;
    P = P0 * (T / T0)^(g / (R * L));
else
    T = T11;
    P = P11 * exp(-g * (h - 11000) / (R * T11));
end

rho = P / (R * T);   % ideal gas law
end
