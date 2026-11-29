function R = specific_heat_relation(Cp, Cv)
% SPECIFIC_HEAT_RELATION  Gas constant from specific heats, R = Cp - Cv
% (all in J/(kg K)). For air, Cp is about 1005 and Cv about 718.

R = Cp - Cv;
end
