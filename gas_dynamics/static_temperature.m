function T = static_temperature(T0, M, gamma)
% STATIC_TEMPERATURE  Static temperature from total (stagnation)
% temperature and Mach number, the reverse of stagnation_temperature.

T = T0 / isentropic_temperature_ratio(M, gamma);
end
