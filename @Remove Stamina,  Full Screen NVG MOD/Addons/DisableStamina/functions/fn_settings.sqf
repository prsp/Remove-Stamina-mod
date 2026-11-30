/*
    X5 Remove Stamina
    Author: X5XFiRE

    Optional CBA settings integration.
    CBA is NOT a required dependency.

    When CBA is present, these settings appear under:
    Options -> Game -> Configure Addons -> X5 Remove Stamina

    Without CBA, the mod uses the defaults below.
*/

private _defaults = [
    ["X5_RemoveStamina_RemoveStamina", true],
    ["X5_RemoveStamina_RemoveFatigue", true],
    ["X5_RemoveStamina_NoWeaponSway", true],
    ["X5_RemoveStamina_AffectAI", true],
    ["X5_RemoveStamina_ReapplyOnRespawn", true]
];

{
    _x params ["_name", "_default"];

    if (isNil {missionNamespace getVariable _name}) then
    {
        missionNamespace setVariable [_name, _default];
    };
} forEach _defaults;

if (
    isClass (configFile >> "CfgPatches" >> "cba_main")
    && {!isNil "CBA_fnc_addSetting"}
) then
{
    private _category = "X5 Remove Stamina";

    [
        "X5_RemoveStamina_RemoveStamina",
        "CHECKBOX",
        ["Remove Stamina", "Disable stamina for the player and affected AI."],
        _category,
        true,
        0,
        {
            call X5_fnc_refresh
        }
    ] call CBA_fnc_addSetting;

    [
        "X5_RemoveStamina_RemoveFatigue",
        "CHECKBOX",
        ["Remove Fatigue", "Disable fatigue and reset current fatigue to zero."],
        _category,
        true,
        0,
        {
            call X5_fnc_refresh
        }
    ] call CBA_fnc_addSetting;

    [
        "X5_RemoveStamina_NoWeaponSway",
        "CHECKBOX",
        ["No Weapon Sway", "Set Custom Aim Coefficient to 0 for affected units."],
        _category,
        true,
        0,
        {
            call X5_fnc_refresh
        }
    ] call CBA_fnc_addSetting;

    [
        "X5_RemoveStamina_AffectAI",
        "CHECKBOX",
        ["Affect AI Teammates", "Apply the selected effects to local AI teammates in the player's group."],
        _category,
        true,
        0,
        {
            call X5_fnc_refresh
        }
    ] call CBA_fnc_addSetting;

    [
        "X5_RemoveStamina_ReapplyOnRespawn",
        "CHECKBOX",
        ["Reapply on Respawn", "Re-apply the selected effects after the player respawns."],
        _category,
        true,
        0,
        {
            call X5_fnc_refresh
        }
    ] call CBA_fnc_addSetting;
};
