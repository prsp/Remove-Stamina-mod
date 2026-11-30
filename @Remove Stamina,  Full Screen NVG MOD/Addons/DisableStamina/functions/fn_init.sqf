/*
    X5 Remove Stamina
    Author: X5XFiRE

    Standalone - no CBA dependency.

    Purpose:
    - Disable the player's Stamina system.
    - Disable the player's Fatigue system.
    - Reset current fatigue to zero.
    - Re-apply the settings after Respawn.
*/

if (!hasInterface) exitWith {};

waitUntil
{
    !isNull player
};

private _disableStaminaAndFatigue =
{
    params ["_unit"];

    if (isNull _unit) exitWith {};

    _unit enableStamina false;
    _unit enableFatigue false;
    _unit setFatigue 0;
};

[player] call _disableStaminaAndFatigue;

player addEventHandler
[
    "Respawn",
    {
        params ["_unit"];

        [_unit] call
        {
            params ["_unit"];

            if (isNull _unit) exitWith {};

            _unit enableStamina false;
            _unit enableFatigue false;
            _unit setFatigue 0;
        };
    }
];
