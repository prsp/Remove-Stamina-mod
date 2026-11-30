/*
    X5 Remove Stamina
    Author: X5XFiRE

    Opens the standalone X5 settings dialog.
*/

if (!hasInterface) exitWith {};
if (dialog) exitWith {};

if !(createDialog "X5_SettingsDialog") exitWith {};

private _settings = [
    [1001, "X5_RemoveStamina_RemoveStamina"],
    [1002, "X5_RemoveStamina_RemoveFatigue"],
    [1003, "X5_RemoveStamina_NoWeaponSway"],
    [1004, "X5_RemoveStamina_AffectAI"],
    [1005, "X5_RemoveStamina_ReapplyOnRespawn"]
];

{
    _x params ["_idc", "_name"];

    private _control = findDisplay 5870 displayCtrl _idc;

    if (!isNull _control) then
    {
        _control cbSetChecked (missionNamespace getVariable [_name, true]);
    };
} forEach _settings;
