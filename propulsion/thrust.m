function F = thrust(m_dot, v_e, P_e, P_a, A_e)
% THRUST  Rocket thrust, F = m_dot * v_e + (P_e - P_a) * A_e
%   m_dot  mass flow rate (kg/s)
%   v_e    exhaust velocity (m/s)
%   P_e    nozzle exit pressure (Pa)
%   P_a    ambient pressure (Pa), 0 in vacuum
%   A_e    nozzle exit area (m^2)
%
% The second term is the pressure thrust: positive when the nozzle is
% underexpanded (exit pressure above ambient), negative when overexpanded.

F = m_dot * v_e + (P_e - P_a) * A_e;
end
