function F = gravitational_force(G, M, m, r)
% GRAVITATIONAL_FORCE  Newton's law of gravitation, F = G M m / r^2
%   r is the distance between the two centers (m).

if r <= 0
    error('Distance has to be greater than zero.');
end
F = G * M * m / r^2;
end
