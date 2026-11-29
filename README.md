# AeroForms X

A menu-driven aerospace calculator in MATLAB. Pick a topic, type in your numbers, get the answer.

It covers the formulas that keep showing up in aerospace classes: lift and drag, the rocket equation, orbits and Hohmann transfers, isentropic flow, the standard atmosphere and a few more. It started as a way to have them all in one place.

## Running it

Open MATLAB, go to this folder and type:

```matlab
main
```

Pick a topic, then a formula, and answer the prompts. Some prompts show a default in brackets, like `[1.225]` for sea-level air density. Press Enter to use it. Everything is in SI units.

## Example: from low Earth orbit to geostationary

```
Pick an option (1-7): 5
G (m^3/(kg s^2)) [6.6743e-11]:
Mass of the body (kg) [5.972e+24]:
Start orbit radius (m): 6678e3
Target orbit radius (m): 42164e3

Burn 1 (onto transfer orbit)  2425.7 m/s
Burn 2 (circularize)          1466.8 m/s
Total                         3892.6 m/s
Transfer time                 5.28 hours
```

That's a 300 km orbit (6378 + 300 km from Earth's center) up to geostationary, and it matches the usual textbook answer of about 3.9 km/s.

## What's in it

| Menu | What you can calculate |
|---|---|
| Aerodynamics | lift, drag, dynamic pressure, L/D, Mach number, Reynolds number |
| Controls | net moment (sum M = I alpha), one PID controller step, static stability check |
| Flight Mechanics | climb rate, acceleration, load factor, turn radius |
| Orbital Mechanics | escape velocity, gravity, circular orbit speed, vis-viva, Hohmann transfer, orbital period |
| Propulsion | thrust, burn time, exhaust velocity, mass flow, Isp, rocket equation |
| Structures & Materials | stress, strain, Hooke's law, cantilever beam deflection |
| Thermodynamics | ideal gas law, R = Cp - Cv, Carnot efficiency |
| Gas Dynamics | P0/P and T0/T, going between static and stagnation conditions |
| Utilities | constants, standard atmosphere (0 to 20 km), unit converter |

## How it's organized

```
main.m                 start here
aerodynamics/          one folder per topic: the formulas plus that topic's menu
controls/
flight_mechanics/
gas_dynamics/
orbital_mechanics/
propulsion/
structures/
thermodynamics/
utilities/             constants, atmosphere, unit converter, input helpers
tests/run_tests.m      checks the formulas against known answers
```

Every formula is its own function, so you can also call them directly, for example `rocket_equation(3000, 2, 1)`.

## Tests

```matlab
run('tests/run_tests.m')
```

It checks the formulas against known values, like the standard atmosphere at 11 km, the LEO to GEO transfer and the Mach 1 flow ratios, and prints `All 18 checks passed.` when everything's right.

## Good to know

- Orbit radii are measured from the center of the body, not the surface.
- The Hohmann transfer assumes two circular orbits in the same plane.
- Turn radius is for a level, coordinated turn.
- The beam formula is only for a cantilever with a load at the tip.
- The standard atmosphere stops at 20 km, because above that the temperature profile changes and this model would be wrong.
- Type plain numbers like `9.81` or `6.67e-11`. Expressions like `2*pi` aren't accepted.

## Ideas for later

- Speed of sound from temperature, so the Mach calculator doesn't need it typed in
- More layers of the standard atmosphere
- Plots, like thrust versus altitude for a given nozzle

## License

MIT, see [LICENSE](LICENSE).
