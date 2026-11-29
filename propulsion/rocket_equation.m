function delta_v = rocket_equation(v_e, m0, mf)
% ROCKET_EQUATION  Tsiolkovsky rocket equation, delta_v = v_e * ln(m0 / mf)
%   v_e  effective exhaust velocity (m/s)
%   m0   mass with propellant (kg)
%   mf   mass after the burn (kg)

if m0 <= 0 || mf <= 0
    error('Masses have to be greater than zero.');
end
if mf > m0
    error('Final mass can''t be bigger than the starting mass.');
end
delta_v = v_e * log(m0 / mf);
end
