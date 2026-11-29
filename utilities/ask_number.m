function x = ask_number(prompt, default)
% ASK_NUMBER  Keep asking until the user types a number.
%   x = ask_number('Mass (kg)')         asks until it gets a number
%   x = ask_number('Gamma', 1.4)        pressing Enter uses 1.4
%
% Plain input() crashes on letters or an empty Enter, so this reads text
% and converts it with str2double, which gives NaN for anything that
% isn't a number. Type plain numbers like 9.81 or 6.67e-11.

if nargin < 2
    default = [];
end

if isempty(default)
    fullPrompt = sprintf('%s: ', prompt);
else
    fullPrompt = sprintf('%s [%g]: ', prompt, default);
end

while true
    txt = strtrim(input(fullPrompt, 's'));
    if isempty(txt) && ~isempty(default)
        x = default;
        return;
    end
    x = str2double(txt);
    if isfinite(x)
        return;
    end
    fprintf('  That''s not a number, try again (like 9.81 or 6.67e-11).\n');
end
end
