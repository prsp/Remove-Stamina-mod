/*
    X5 Remove Stamina
    Author: X5XFiRE

    Standalone - no CBA dependency.
*/

if (!hasInterface) exitWith {};

waitUntil
{
    !isNull player
};

player enableStamina false;
player enableFatigue false;

player addEventHandler
[
    "Respawn",
    {
        params ["_unit"];

        _unit enableStamina false;
        _unit enableFatigue false;
    }
];
