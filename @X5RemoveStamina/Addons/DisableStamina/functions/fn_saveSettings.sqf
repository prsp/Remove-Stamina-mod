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
    [1005, "X5_RemoveStamina_ReapplyOnRespawn"],
    [1006, "X5_Earplugs_ShowNotifications"]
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

private _volumeSlider = _display displayCtrl 1101;
private _fadeSlider = _display displayCtrl 1102;

if (!isNull _volumeSlider) then
{
    private _volume = sliderPosition _volumeSlider;

    missionNamespace setVariable ["X5_Earplugs_Volume", _volume];
    profileNamespace setVariable ["X5_Earplugs_Volume", _volume];
};

if (!isNull _fadeSlider) then
{
    private _fadeDuration = sliderPosition _fadeSlider;

    missionNamespace setVariable ["X5_Earplugs_FadeDuration", _fadeDuration];
    profileNamespace setVariable ["X5_Earplugs_FadeDuration", _fadeDuration];
};

saveProfileNamespace;

call X5_fnc_refresh;

closeDialog 1;
