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

private _volumeSlider = findDisplay 5870 displayCtrl 1101;
private _fadeSlider = findDisplay 5870 displayCtrl 1102;

if (!isNull _volumeSlider) then
{
    _volumeSlider sliderSetRange [0, 1];
    _volumeSlider sliderSetPosition (missionNamespace getVariable ["X5_Earplugs_Volume", 0.20]);
};

if (!isNull _fadeSlider) then
{
    _fadeSlider sliderSetRange [0.5, 5];
    _fadeSlider sliderSetPosition (missionNamespace getVariable ["X5_Earplugs_FadeDuration", 2]);
};

private _notificationControl = findDisplay 5870 displayCtrl 1006;

if (!isNull _notificationControl) then
{
    _notificationControl cbSetChecked (missionNamespace getVariable ["X5_Earplugs_ShowNotifications", true]);
};
