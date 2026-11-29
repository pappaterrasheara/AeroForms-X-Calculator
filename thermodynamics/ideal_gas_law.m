function P = ideal_gas_law(rho, R, T)
% IDEAL_GAS_LAW  P = rho * R * T
%   rho  density (kg/m^3)
%   R    specific gas constant (J/(kg K)), 287.058 for air
%   T    temperature (K)
%   P    pressure (Pa)

P = rho * R * T;
end
