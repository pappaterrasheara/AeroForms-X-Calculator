function orbital_mechanics_menu()
% ORBITAL_MECHANICS_MENU  Orbits, escape speed and Hohmann transfers.
% Defaults in [brackets] are for Earth. All radii are from the center
% of the body, so add Earth's radius (6371 km) to an altitude.

while true
    clc;
    fprintf('=== Orbital Mechanics ===\n');
    fprintf('(radii are from the center of the body, not the surface)\n\n');
    fprintf('1. Escape velocity\n');
    fprintf('2. Gravitational force\n');
    fprintf('3. Circular orbit speed\n');
    fprintf('4. Speed anywhere on an orbit (vis-viva)\n');
    fprintf('5. Hohmann transfer\n');
    fprintf('6. Orbital period (Kepler''s third law)\n');
    fprintf('7. Back to main menu\n');

    choice = ask_choice(7);
    if choice == 7
        return;
    end

    C = constants();
    try
        switch choice
            case 1
                G = ask_number('G (m^3/(kg s^2))', C.G);
                M = ask_number('Mass of the body (kg)', C.Earth_mass);
                r = ask_number('Radius from center (m)', C.Earth_radius);
                fprintf('\nEscape velocity = %.1f m/s\n', escape_velocity(G, M, r));

            case 2
                G = ask_number('G (m^3/(kg s^2))', C.G);
                M = ask_number('Mass of the first body (kg)', C.Earth_mass);
                m = ask_number('Mass of the second body (kg)');
                r = ask_number('Distance between centers (m)');
                fprintf('\nGravitational force = %.3f N\n', gravitational_force(G, M, m, r));

            case 3
                G = ask_number('G (m^3/(kg s^2))', C.G);
                M = ask_number('Mass of the body (kg)', C.Earth_mass);
                r = ask_number('Orbit radius from center (m)');
                fprintf('\nCircular orbit speed = %.1f m/s\n', orbital_velocity(G, M, r));

            case 4
                G = ask_number('G (m^3/(kg s^2))', C.G);
                M = ask_number('Mass of the body (kg)', C.Earth_mass);
                r = ask_number('Current distance from center (m)');
                a = ask_number('Semi-major axis (m)');
                fprintf('\nSpeed = %.1f m/s\n', vis_viva_equation(G, M, r, a));

            case 5
                G = ask_number('G (m^3/(kg s^2))', C.G);
                M = ask_number('Mass of the body (kg)', C.Earth_mass);
                r1 = ask_number('Start orbit radius (m)');
                r2 = ask_number('Target orbit radius (m)');
                [dv1, dv2, dv_total, t] = hohmann_transfer_delta_v(G, M, r1, r2);
                fprintf('\nBurn 1 (onto transfer orbit)  %.1f m/s\n', dv1);
                fprintf('Burn 2 (circularize)          %.1f m/s\n', dv2);
                fprintf('Total                         %.1f m/s\n', dv_total);
                fprintf('Transfer time                 %.2f hours\n', t / 3600);

            case 6
                a = ask_number('Semi-major axis (m)');
                mu = ask_number('mu = G*M (m^3/s^2)', C.mu_Earth);
                T = kepler_third_law(a, mu);
                fprintf('\nPeriod = %.1f s (%.2f minutes)\n', T, T / 60);
        end
    catch err
        fprintf('\nCouldn''t calculate that: %s\n', err.message);
    end
    wait_for_key();
end
end
