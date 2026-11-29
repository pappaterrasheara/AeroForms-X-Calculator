function RC = climb_rate(V, gamma_deg)
% CLIMB_RATE  Rate of climb RC = V * sin(gamma)
%   V          true airspeed (m/s)
%   gamma_deg  flight path angle (degrees)
%   RC         vertical speed (m/s)

RC = V * sind(gamma_deg);
end
