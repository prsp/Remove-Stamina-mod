/*
    X5 Remove Stamina
    Author: X5XFiRE

    Saves the standalone X5 settings to the player's Arma 3 profile.
*/

if (!hasInterface) exitWith {};

private _display = findDisplay 5870;

if (isNull _display) exitWith {};

private _settings = [
    [1001, "X5_RemoveStamina_RemoveStamina"],
    [1002, "X5_RemoveStamina_RemoveFatigue"],
    [1003, "X5_RemoveStamina_NoWeaponSway"],
    [1004, "X5_RemoveStamina_AffectAI"],
    [1005, "X5_RemoveStamina_ReapplyOnRespawn"]
];

{
    _x params ["_idc", "_name"];

    private _control = _display displayCtrl _idc;

    if (!isNull _control) then
    {
        private _value = cbChecked _control;

        missionNamespace setVariable [_name, _value];
        profileNamespace setVariable [_name, _value];
    };
} forEach _settings;

saveProfileNamespace;

call X5_fnc_refresh;

closeDialog 1;
