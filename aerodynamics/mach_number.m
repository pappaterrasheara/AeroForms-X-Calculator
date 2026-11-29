function M = mach_number(V, a)
% MACH_NUMBER  M = V / a
%   V  speed (m/s)
%   a  speed of sound (m/s), about 340 m/s at sea level

if a <= 0
    error('Speed of sound has to be greater than zero.');
end
M = V / a;
end
