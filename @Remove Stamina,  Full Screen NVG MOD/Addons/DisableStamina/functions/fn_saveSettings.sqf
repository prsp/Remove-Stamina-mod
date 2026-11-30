/*
    X5 Remove Stamina
    Author: X5XFiRE

    Saves standalone X5 settings to the player's profile.
*/

if (!hasInterface) exitWith {};

private _display = findDisplay 5870;
if (isNull _display) exitWith {};

private _settings = [
    ["X5_RemoveStamina_RemoveStamina", cbChecked (_display displayCtrl 1001)],
    ["X5_RemoveStamina_RemoveFatigue", cbChecked (_display displayCtrl 1002)],
    ["X5_RemoveStamina_NoWeaponSway", cbChecked (_display displayCtrl 1003)],
    ["X5_RemoveStamina_AffectAI", cbChecked (_display displayCtrl 1004)],
    ["X5_RemoveStamina_ReapplyOnRespawn", cbChecked (_display displayCtrl 1005)]
];

{
    _x params ["_name", "_value"];

    missionNamespace setVariable [_name, _value];
    profileNamespace setVariable [_name, _value];
} forEach _settings;

saveProfileNamespace;
call X5_fnc_refresh;

closeDialog 0;
