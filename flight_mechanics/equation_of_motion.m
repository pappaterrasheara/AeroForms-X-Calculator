function a = equation_of_motion(F, m)
% EQUATION_OF_MOTION  Newton's 2nd law, a = F / m
%   F  net force (N)
%   m  mass (kg)
%   a  acceleration (m/s^2)

if m <= 0
    error('Mass has to be greater than zero.');
end
a = F / m;
end
