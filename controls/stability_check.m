function [pitchStable, yawStable] = stability_check(Cm_alpha, Cn_beta)
% STABILITY_CHECK  Static stability from two stability derivatives.
%   Cm_alpha  change in pitching moment with angle of attack (1/rad)
%   Cn_beta   change in yawing moment with sideslip (1/rad)
%
% Pitch: if the nose goes up, a stable plane pushes it back down,
%        so Cm_alpha has to be negative.
% Yaw:   if the plane slips sideways, a stable plane turns back into the
%        wind (weathercock stability), so Cn_beta has to be positive.

pitchStable = Cm_alpha < 0;
yawStable = Cn_beta > 0;
end
