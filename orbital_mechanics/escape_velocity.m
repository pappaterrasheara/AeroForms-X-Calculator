function v_esc = escape_velocity(G, M, r)
% ESCAPE_VELOCITY  Speed needed to leave a body's gravity: sqrt(2 G M / r)
%   r is measured from the center of the body, not from the surface.

if r <= 0
    error('Radius has to be greater than zero.');
end
v_esc = sqrt(2 * G * M / r);
end
