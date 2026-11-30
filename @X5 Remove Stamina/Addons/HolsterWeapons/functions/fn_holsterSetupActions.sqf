/*
    X5 Holster Weapons
    Creates the player actions used by the holster system.
*/

if (!hasInterface) exitWith {};
if (isNull player) exitWith {};

private _oldActions = player getVariable ["X5_HolsterWeapons_Actions", []];

{
    player removeAction _x;
} forEach _oldActions;

private _hideAction = player addAction
[
    "Hide weapon",
    {
        params ["_target", "_caller"];
        [_caller] call X5_fnc_holsterHideWeapon;
    },
    [],
    0,
    false,
    true,
    "buldTerrainShowNode",
    "vehicle _target == _target && currentWeapon _target != "" && currentWeapon _target != binocular _target"
];

private _putAction = player addAction
[
    "Put weapon on back",
    {
        params ["_target", "_caller"];
        [_caller] call X5_fnc_holsterPutWeaponOnBack;
    },
    [],
    1,
    false,
    true,
    "SwitchWeapon",
    "vehicle _target == _target && primaryWeapon _target != "" && isNil { _target getVariable [""X5_HolsterWeapons_Weapon"", nil] }"
];

private _takeAction = player addAction
[
    "Take weapon back",
    {
        params ["_target", "_caller"];
        [_caller] call X5_fnc_holsterTakeWeaponBack;
    },
    [],
    1,
    false,
    true,
    "SwitchWeapon",
    "vehicle _target == _target && !isNil { _target getVariable [""X5_HolsterWeapons_Weapon"", nil] }"
];

player setVariable
[
    "X5_HolsterWeapons_Actions",
    [_hideAction, _putAction, _takeAction]
];
