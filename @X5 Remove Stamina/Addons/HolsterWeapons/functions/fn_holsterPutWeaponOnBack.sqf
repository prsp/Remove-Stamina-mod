/*
    X5 Holster Weapons
    Stores the current primary weapon and displays it on the unit's back.

    Uses Weapon_Empty as a persistent weapon holder.
    The holder receives the complete weaponsItems configuration so
    the weapon and its attachments/magazine state are preserved.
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

_holder attachTo [_unit, [0.05, -0.03, -0.03], "launcher"];

_unit setVariable ["X5_HolsterWeapons_Weapon", _primaryData];
_unit setVariable ["X5_HolsterWeapons_Holder", _holder];

_unit removeWeapon _weapon;

/*
    Keep the holder aligned with the character's back.
    Weapon_Empty contains the actual weapon model, so no helper unit
    or temporary animation is required.
*/
private _eh = addMissionEventHandler
[
    "EachFrame",
    {
        private _unit = player;
        private _holder = _unit getVariable ["X5_HolsterWeapons_Holder", objNull];

        if (isNull _holder) exitWith
        {
            removeMissionEventHandler ["EachFrame", _thisEventHandler];
        };

        _holder setVectorDirAndUp
        [
            vectorDir _unit,
            vectorUp _unit
        ];
    }
];

_unit setVariable ["X5_HolsterWeapons_EachFrameEH", _eh];
