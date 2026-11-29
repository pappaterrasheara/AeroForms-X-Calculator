function m_dot = mass_flow_rate(F, v_e)
% MASS_FLOW_RATE  m_dot = F / v_e
% Uses only the momentum part of thrust (ignores pressure thrust), which
% is exact when v_e is the effective exhaust velocity.

if v_e <= 0
    error('Exhaust velocity has to be greater than zero.');
end
m_dot = F / v_e;
end
