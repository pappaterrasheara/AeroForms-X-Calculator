function n = load_factor(L, W)
% LOAD_FACTOR  n = L / W, the "g's" the aircraft is pulling.

if W <= 0
    error('Weight has to be greater than zero.');
end
n = L / W;
end
