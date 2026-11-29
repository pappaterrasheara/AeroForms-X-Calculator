function result = unit_converter(value, fromUnit, toUnit)
% UNIT_CONVERTER  Convert between common engineering units.
%   unit_converter(100, 'm/s', 'km/h')    -> 360
%   unit_converter(1, 'atm', 'psi')       -> 14.696
%
% Every unit is stored with its size in SI, so any two units of the same
% kind convert to each other (psi to atm works, not just psi to Pa).
% Unit names aren't case sensitive.

% name, kind, how many SI units one of it is
units = {
    'm/s',   'speed',    1
    'km/h',  'speed',    1/3.6
    'mph',   'speed',    0.44704
    'knots', 'speed',    1852/3600
    'kg',    'mass',     1
    'lb',    'mass',     0.45359237
    'n',     'force',    1
    'lbf',   'force',    4.4482216152605
    'pa',    'pressure', 1
    'kpa',   'pressure', 1000
    'bar',   'pressure', 1e5
    'atm',   'pressure', 101325
    'psi',   'pressure', 6894.757293168
    'm',     'length',   1
    'km',    'length',   1000
    'ft',    'length',   0.3048
};

fromUnit = lower(strtrim(fromUnit));
toUnit = lower(strtrim(toUnit));
iFrom = find(strcmp(units(:, 1), fromUnit));
iTo = find(strcmp(units(:, 1), toUnit));

if isempty(iFrom) || isempty(iTo)
    error('Unknown unit. Supported: %s', strjoin(units(:, 1)', ', '));
end
if ~strcmp(units{iFrom, 2}, units{iTo, 2})
    error('Can''t convert %s (%s) to %s (%s).', fromUnit, units{iFrom, 2}, toUnit, units{iTo, 2});
end

result = value * units{iFrom, 3} / units{iTo, 3};
end
