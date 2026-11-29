function T0 = stagnation_temperature(T, M, gamma)
% STAGNATION_TEMPERATURE  Total temperature from static temperature and Mach number.

T0 = T * isentropic_temperature_ratio(M, gamma);
end
