/*
    X5 Holster Weapons
    Author: X5XFiRE

    Standalone initialization.
    No CBA dependency.
*/

if (!hasInterface) exitWith {};

waitUntil
{
    !isNull player
};

player setVariable ["X5_HolsterWeapons_Slots", [], false];
player setVariable ["X5_HolsterWeapons_EachFrameEH", -1, false];

[player] call X5_fnc_holsterSetupActions;

player addEventHandler
[
    "Respawn",
    {
        params ["_unit"];

        [_unit] call X5_fnc_holsterCleanup;

        _unit setVariable ["X5_HolsterWeapons_Slots", [], false];
        _unit setVariable ["X5_HolsterWeapons_EachFrameEH", -1, false];

        [_unit] call X5_fnc_holsterSetupActions;
    }
];
