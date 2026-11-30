/*
    X5 Holster Weapons
    Creates the player actions used by the holster system.

    Primary weapons:
    - Up to two rifles can be stored on the back.
    - Put weapon on back is shown while a primary weapon is held
      and fewer than two rifles are stored.
    - Take weapon back retrieves the leftmost stored rifle.

    Handgun:
    - Hide weapon is shown only while a handgun is equipped.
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
    "vehicle _target == _target && {currentWeapon _target != ''} && {currentWeapon _target == handgunWeapon _target}"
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
    "vehicle _target == _target && {primaryWeapon _target != ''} && {count (_target getVariable ['X5_HolsterWeapons_Slots', []]) < 2}"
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
    "vehicle _target == _target && {count (_target getVariable ['X5_HolsterWeapons_Slots', []]) > 0}"
];

player setVariable
[
    "X5_HolsterWeapons_Actions",
    [_hideAction, _putAction, _takeAction]
];
