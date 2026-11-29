function P = static_pressure(P0, M, gamma)
% STATIC_PRESSURE  Static pressure from total (stagnation) pressure and
% Mach number, the reverse of stagnation_pressure.

P = P0 / isentropic_pressure_ratio(M, gamma);
end
