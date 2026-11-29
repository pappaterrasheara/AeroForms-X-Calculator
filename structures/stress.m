function sigma = stress(F, A)
% STRESS  Normal stress, sigma = F / A (Pa)

if A <= 0
    error('Area has to be greater than zero.');
end
sigma = F / A;
end
