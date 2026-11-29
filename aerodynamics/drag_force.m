function D = drag_force(rho, V, S, Cd)
% DRAG_FORCE  D = 0.5 * rho * V^2 * S * Cd
%   rho  air density (kg/m^3)
%   V    airspeed (m/s)
%   S    reference area (m^2)
%   Cd   drag coefficient
%   D    drag (N)

D = 0.5 * rho * V^2 * S * Cd;
end
