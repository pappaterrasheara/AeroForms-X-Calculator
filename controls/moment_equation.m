function M = moment_equation(I, alpha)
% MOMENT_EQUATION  Sum of moments = I * alpha (Newton's 2nd law for rotation)
%   I      moment of inertia (kg m^2)
%   alpha  angular acceleration (rad/s^2)
%   M      net moment (N m)

M = I * alpha;
end
