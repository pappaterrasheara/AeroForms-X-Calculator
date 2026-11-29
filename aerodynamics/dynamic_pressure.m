function q = dynamic_pressure(rho, V)
% DYNAMIC_PRESSURE  q = 0.5 * rho * V^2, in Pa.
% It's the part that lift and drag have in common.

q = 0.5 * rho * V^2;
end
