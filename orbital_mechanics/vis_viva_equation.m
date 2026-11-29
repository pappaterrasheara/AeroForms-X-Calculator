function v = vis_viva_equation(G, M, r, a)
% VIS_VIVA_EQUATION  Speed anywhere on an orbit: v = sqrt(G M (2/r - 1/a))
%   r  current distance from the center (m)
%   a  semi-major axis (m)
%
% On an ellipse r can't be more than 2a (the far end is at most 2a away),
% otherwise the square root goes negative.

if r <= 0 || a <= 0
    error('r and a have to be greater than zero.');
end
if r > 2 * a
    error('r can''t be more than 2a on an ellipse (r = %g, 2a = %g).', r, 2 * a);
end
v = sqrt(G * M * (2 / r - 1 / a));
end
