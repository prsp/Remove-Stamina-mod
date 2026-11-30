/*
    X5 Holster Weapons
    Stores the current primary weapon and displays it vertically
    against the player's back.

    The weapon holder is attached to Spine3 so it follows the
    character's upper-body movement instead of being attached to
    the launcher proxy.

    Position/orientation are relative to the player's model space.
*/

params ["_unit"];

if (isNull _unit) exitWith {};
if (!local _unit) exitWith {};
if (vehicle _unit != _unit) exitWith {};
if (primaryWeapon _unit == "") exitWith {};
if (!isNil {_unit getVariable "X5_HolsterWeapons_Weapon"}) exitWith {};

private _primaryData = (weaponsItems _unit) select
{
    (_x select 0) == (primaryWeapon _unit)
};

if (_primaryData isEqualTo []) exitWith {};

_primaryData = _primaryData select 0;

private _weapon = _primaryData select 0;

private _holder = createVehicle
[
    "Weapon_Empty",
    getPosATL _unit,
    [],
    0,
    "CAN_COLLIDE"
];

_holder addWeaponWithAttachmentsCargoGlobal [_primaryData, 1];

/*
    Attach to the upper back.
    In player model space:
    X = left/right
    Y = back/front
    Z = down/up

    Negative Y moves the holder toward the back.
    The weapon's long axis is rotated vertically so the barrel
    points upward, matching the normal rifle-on-back appearance.
*/
_holder attachTo
[
    _unit,
    [0.12, -0.08, 0.05],
    "Spine3",
    true
];

_holder setVectorDirAndUp
[
    [0, 0, 1],
    [0, 1, 0]
];

_unit setVariable ["X5_HolsterWeapons_Weapon", _primaryData];
_unit setVariable ["X5_HolsterWeapons_Holder", _holder];

_unit removeWeapon _weapon;
