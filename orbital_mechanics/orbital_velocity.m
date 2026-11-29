function v = orbital_velocity(G, M, r)
% ORBITAL_VELOCITY  Speed of a circular orbit, v = sqrt(G M / r)
%   r is measured from the center of the body.

if r <= 0
    error('Radius has to be greater than zero.');
end
v = sqrt(G * M / r);
end
