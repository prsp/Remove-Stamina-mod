/*
    X5 Remove Stamina
    Author: X5XFiRE

    Re-applies the current X5 settings to the player and group AI.
    When Affect AI is disabled, AI settings are restored to normal.
*/

if (!hasInterface) exitWith {};
if (isNull player) exitWith {};

[player] call X5_fnc_disableUnit;

{
    if (local _x) then
    {
        [_x] call X5_fnc_disableUnit;
    };
} forEach (units group player);
