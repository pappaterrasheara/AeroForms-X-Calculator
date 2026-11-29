function P0 = stagnation_pressure(P, M, gamma)
% STAGNATION_PRESSURE  Total pressure from static pressure and Mach number.

P0 = P * isentropic_pressure_ratio(M, gamma);
end
