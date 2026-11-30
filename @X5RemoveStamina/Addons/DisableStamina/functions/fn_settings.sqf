/*
    X5 Remove Stamina
    Author: X5XFiRE

    Standalone settings storage.
    No CBA dependency.

    Settings are stored in the player's profileNamespace and loaded
    automatically when the mod initializes.
*/

private _defaults = [
    ["X5_RemoveStamina_RemoveStamina", true],
    ["X5_RemoveStamina_RemoveFatigue", true],
    ["X5_RemoveStamina_NoWeaponSway", true],
    ["X5_RemoveStamina_AffectAI", true],
    ["X5_RemoveStamina_ReapplyOnRespawn", true],

    ["X5_Earplugs_Volume", 0.20],
    ["X5_Earplugs_FadeDuration", 2],
    ["X5_Earplugs_ShowNotifications", true]
];

{
    _x params ["_name", "_default"];

    missionNamespace setVariable [
        _name,
        profileNamespace getVariable [_name, _default]
    ];
} forEach _defaults;
