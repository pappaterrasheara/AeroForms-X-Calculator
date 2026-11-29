function R = turn_radius(V, g, bank_deg)
% TURN_RADIUS  Radius of a level, coordinated turn: R = V^2 / (g * tan(bank))
%   V         airspeed (m/s)
%   g         gravity (m/s^2)
%   bank_deg  bank angle (degrees), between 0 and 90

if bank_deg <= 0 || bank_deg >= 90
    error('Bank angle has to be between 0 and 90 degrees.');
end
R = V^2 / (g * tand(bank_deg));
end
