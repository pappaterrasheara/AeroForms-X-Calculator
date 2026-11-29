function main()
% AeroForms X: main menu.
% Run this file, pick a topic, and each topic opens its own menu of formulas.

% Add this folder and all its subfolders to the path, so main works
% even if MATLAB's current folder is somewhere else.
projectRoot = fileparts(mfilename('fullpath'));
addpath(genpath(projectRoot));

% Menu name + the function that opens it. To add a module, add a row here.
modules = {
    'Aerodynamics',            @aerodynamics_menu
    'Controls',                @controls_menu
    'Flight Mechanics',        @flight_mechanics_menu
    'Orbital Mechanics',       @orbital_mechanics_menu
    'Propulsion',              @propulsion_menu
    'Structures & Materials',  @structures_menu
    'Thermodynamics',          @thermodynamics_menu
    'Gas Dynamics',            @gas_dynamics_menu
    'Utilities',               @utilities_menu
};
nModules = size(modules, 1);
exitChoice = nModules + 1;

while true
    clc;
    fprintf('======================================\n');
    fprintf('            AEROFORMS X\n');
    fprintf('======================================\n\n');
    for k = 1:nModules
        fprintf('%2d. %s\n', k, modules{k, 1});
    end
    fprintf('%2d. Exit\n', exitChoice);

    choice = ask_choice(exitChoice);
    if choice == exitChoice
        disp('See you next time.');
        return;
    end
    modules{choice, 2}();   % open the chosen module's menu
end
end
