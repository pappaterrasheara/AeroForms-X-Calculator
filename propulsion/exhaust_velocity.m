function v_e = exhaust_velocity(Isp, g0)
% EXHAUST_VELOCITY  Effective exhaust velocity from specific impulse,
% v_e = Isp * g0 (use g0 = 9.80665 m/s^2, standard gravity).

v_e = Isp * g0;
end
