function ratio = isentropic_pressure_ratio(M, gamma)
% ISENTROPIC_PRESSURE_RATIO  P0/P = (1 + (gamma-1)/2 * M^2)^(gamma/(gamma-1))
% Total (stagnation) to static pressure, for isentropic flow.
%   M      Mach number
%   gamma  ratio of specific heats, 1.4 for air

ratio = isentropic_temperature_ratio(M, gamma)^(gamma / (gamma - 1));
end
