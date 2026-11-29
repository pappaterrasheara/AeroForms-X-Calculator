function epsilon = strain(delta_L, L)
% STRAIN  Normal strain, epsilon = change in length / original length
% (no units).

if L <= 0
    error('Original length has to be greater than zero.');
end
epsilon = delta_L / L;
end
