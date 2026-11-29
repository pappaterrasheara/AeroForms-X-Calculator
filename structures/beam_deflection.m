function delta = beam_deflection(F, L, E, I)
% BEAM_DEFLECTION  Tip deflection of a cantilever beam with a point load
% at the free end: delta = F L^3 / (3 E I)
%   F  load at the tip (N)
%   L  beam length (m)
%   E  Young's modulus (Pa), about 70e9 for aluminum
%   I  area moment of inertia of the cross-section (m^4)
%
% Only this one case (cantilever, load at the tip). Other supports and
% loads have different formulas.

if E <= 0 || I <= 0
    error('E and I have to be greater than zero.');
end
delta = F * L^3 / (3 * E * I);
end
