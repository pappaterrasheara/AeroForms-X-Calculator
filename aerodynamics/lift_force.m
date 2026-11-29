function L = lift_force(rho, V, S, Cl)
% LIFT_FORCE  L = 0.5 * rho * V^2 * S * Cl
%   rho  air density (kg/m^3)
%   V    airspeed (m/s)
%   S    wing area (m^2)
%   Cl   lift coefficient
%   L    lift (N)

L = 0.5 * rho * V^2 * S * Cl;
end
