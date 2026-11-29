function ratio = lift_to_drag_ratio(L, D)
% LIFT_TO_DRAG_RATIO  L/D, how much lift you get for each newton of drag.

if D == 0
    error('Drag can''t be zero.');
end
ratio = L / D;
end
