function [dv1, dv2, dv_total, t_transfer] = hohmann_transfer_delta_v(G, M, r1, r2)
% HOHMANN_TRANSFER_DELTA_V  Burns for a Hohmann transfer between two
% circular, coplanar orbits.
%   r1, r2      radii of the start and target orbits, from the center (m)
%   dv1         burn to get onto the transfer ellipse (m/s)
%   dv2         burn to circularize at the target orbit (m/s)
%   dv_total    dv1 + dv2
%   t_transfer  time spent on the transfer, half an ellipse (s)
%
% The burns are given as sizes (always positive). Going to a lower
% orbit works too, the burns are just slowing down instead.

if r1 <= 0 || r2 <= 0
    error('Orbit radii have to be greater than zero.');
end

mu = G * M;
a_transfer = (r1 + r2) / 2;

v1 = sqrt(mu / r1);                                % circular speed, start orbit
v2 = sqrt(mu / r2);                                % circular speed, target orbit
v_transfer_1 = sqrt(mu * (2 / r1 - 1 / a_transfer));  % vis-viva at r1
v_transfer_2 = sqrt(mu * (2 / r2 - 1 / a_transfer));  % vis-viva at r2

dv1 = abs(v_transfer_1 - v1);
dv2 = abs(v2 - v_transfer_2);
dv_total = dv1 + dv2;
t_transfer = pi * sqrt(a_transfer^3 / mu);
end
