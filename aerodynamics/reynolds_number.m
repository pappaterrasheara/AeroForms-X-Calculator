function Re = reynolds_number(rho, V, L, mu)
% REYNOLDS_NUMBER  Re = rho * V * L / mu
%   rho  density (kg/m^3)
%   V    speed (m/s)
%   L    characteristic length, like chord length (m)
%   mu   dynamic viscosity (Pa s), about 1.81e-5 for air at sea level

if mu <= 0
    error('Viscosity has to be greater than zero.');
end
Re = rho * V * L / mu;
end
