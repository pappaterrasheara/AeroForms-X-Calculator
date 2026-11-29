function t = burn_time(m0, mf, m_dot)
% BURN_TIME  How long the propellant lasts at a constant flow rate.
%   t = (m0 - mf) / m_dot, where m0 - mf is the propellant burned.

if m_dot <= 0
    error('Mass flow rate has to be greater than zero.');
end
if mf > m0
    error('Final mass can''t be bigger than the starting mass.');
end
t = (m0 - mf) / m_dot;
end
