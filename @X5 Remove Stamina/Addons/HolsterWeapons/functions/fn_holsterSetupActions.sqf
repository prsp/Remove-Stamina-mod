/*
    X5 Holster Weapons
    Creates the player actions used by the holster system.

    The action conditions are intentionally simple.
    Weapon-state validation is handled by the called functions.
    This avoids nested string parsing issues in addAction conditions.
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
    "",
    "vehicle _target == _target"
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
    "",
    "vehicle _target == _target"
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
    "",
    "vehicle _target == _target"
];

player setVariable
[
    "X5_HolsterWeapons_Actions",
    [_hideAction, _putAction, _takeAction]
];
