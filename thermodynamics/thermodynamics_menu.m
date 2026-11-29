function thermodynamics_menu()
% THERMODYNAMICS_MENU  Ideal gas, specific heats and Carnot efficiency.
% (Mach-number flow relations are in the Gas Dynamics menu.)

while true
    clc;
    fprintf('=== Thermodynamics ===\n');
    fprintf('1. Pressure from the ideal gas law (P = rho R T)\n');
    fprintf('2. Gas constant from specific heats (R = Cp - Cv)\n');
    fprintf('3. Carnot efficiency\n');
    fprintf('4. Back to main menu\n');

    choice = ask_choice(4);
    if choice == 4
        return;
    end

    C = constants();
    try
        switch choice
            case 1
                rho = ask_number('Density (kg/m^3)', C.rho0);
                R = ask_number('Specific gas constant (J/(kg K))', C.R_air);
                T = ask_number('Temperature (K)', C.T0);
                fprintf('\nPressure = %.1f Pa\n', ideal_gas_law(rho, R, T));

            case 2
                Cp = ask_number('Cp (J/(kg K))', 1005);
                Cv = ask_number('Cv (J/(kg K))', 718);
                fprintf('\nR = %.1f J/(kg K)\n', specific_heat_relation(Cp, Cv));

            case 3
                T_hot = ask_number('Hot side temperature (K)');
                T_cold = ask_number('Cold side temperature (K)');
                eta = thermal_efficiency(T_hot, T_cold);
                fprintf('\nCarnot efficiency = %.4f (%.1f%%)\n', eta, 100 * eta);
        end
    catch err
        fprintf('\nCouldn''t calculate that: %s\n', err.message);
    end
    wait_for_key();
end
end
