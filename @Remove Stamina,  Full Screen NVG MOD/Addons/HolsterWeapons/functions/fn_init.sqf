/*
    X5 Holster Weapons
    Ported from the legacy AALSSW.sqf weapon-on-back script.

    Standalone addon. No CBA dependency.
*/

if (!hasInterface) exitWith {};

waitUntil { !isNull player };

[] call X5_fnc_setupActions;

player addEventHandler ["Respawn", {
    params ["_unit"];

    if (isNull _unit) exitWith {};
    [_unit] call X5_fnc_cleanup;
    [] call X5_fnc_setupActions;
}];

player addEventHandler ["Killed", {
    params ["_unit"];
    [_unit] call X5_fnc_cleanup;
}];