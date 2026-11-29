function sigma = hookes_law(E, epsilon)
% HOOKES_LAW  Stress from strain in the elastic range, sigma = E * epsilon
%   E        Young's modulus (Pa)
%   epsilon  strain (no units)
% Only holds before the material yields.

sigma = E * epsilon;
end
