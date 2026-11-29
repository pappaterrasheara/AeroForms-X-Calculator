function choice = ask_choice(nOptions)
% ASK_CHOICE  Ask for a menu option from 1 to nOptions, and keep asking
% until the answer is actually one of them.

while true
    choice = str2double(input(sprintf('\nPick an option (1-%d): ', nOptions), 's'));
    if isfinite(choice) && choice >= 1 && choice <= nOptions && choice == floor(choice)
        return;
    end
    fprintf('  Pick a whole number from 1 to %d.\n', nOptions);
end
end
