function ratio = isentropic_temperature_ratio(M, gamma)
% ISENTROPIC_TEMPERATURE_RATIO  T0/T = 1 + (gamma-1)/2 * M^2
% Total (stagnation) to static temperature. This one holds for any
% adiabatic flow, not just isentropic.

if M < 0
    error('Mach number can''t be negative.');
end
if gamma <= 1
    error('Gamma has to be greater than 1.');
end
ratio = 1 + (gamma - 1) / 2 * M^2;
end
