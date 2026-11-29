function eta = thermal_efficiency(T_hot, T_cold)
% THERMAL_EFFICIENCY  Carnot efficiency, eta = 1 - T_cold / T_hot
% Temperatures in kelvin. It's the best any heat engine between those two
% temperatures could possibly do, real engines get less.

if T_hot <= 0 || T_cold <= 0
    error('Temperatures have to be in kelvin and greater than zero.');
end
if T_cold >= T_hot
    error('The hot side has to be hotter than the cold side.');
end
eta = 1 - T_cold / T_hot;
end
