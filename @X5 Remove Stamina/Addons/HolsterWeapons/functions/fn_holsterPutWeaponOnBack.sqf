/*
    X5 Holster Weapons

    Based on the original AALSSW weapon-on-back implementation.

    The original script uses:
    - a temporary VirtualMan_F to load the weapon
    - Weapon_Empty as the visible holder
    - an EachFrame vector calculation based on the player's
      shoulder/spine selections

    This preserves the original back-placement method instead of
    using a fixed XYZ/rotation offset.
*/

params ["_unit"];

if (isNull _unit) exitWith {};
if (!local _unit) exitWith {};
if (vehicle _unit != _unit) exitWith {};
if (primaryWeapon _unit == "") exitWith {};
if (!isNil {_unit getVariable ["X5_HolsterWeapons_Weapon", nil]}) exitWith {};

private _primaryWeapon = [];

{
    if ((_x select 0) == (primaryWeapon _unit)) exitWith
    {
        _primaryWeapon = +_x;
    };
} forEach (weaponsItems _unit);

if (_primaryWeapon isEqualTo []) exitWith {};

private _baseWeapon = _primaryWeapon select 0;

/*
    Create a temporary unit exactly as the original script does.
    This is used to make Arma's PutWeapon action populate
    Weapon_Empty with the real weapon model.
*/
private _man = createAgent
[
    "VirtualMan_F",
    (_unit modelToWorld [0, -2, 0]),
    [],
    0,
    "NONE"
];

_man attachTo [_unit, [0, 0, 10], "pelvis"];
_man setAnimSpeedCoef 100;
_man allowDamage false;

_man addWeapon _baseWeapon;
removeAllPrimaryWeaponItems _man;

for "_i" from 1 to ((count _primaryWeapon) - 1) do
{
    _man addWeaponItem [_baseWeapon, _primaryWeapon select _i];
};

/*
    Create the visible weapon holder using the same attachment point
    as the original AALSSW script.
*/
private _holder = "Weapon_Empty" createVehicle (getPosATL _unit);

_holder attachTo
[
    _unit,
    [0.05, -0.03, -0.03],
    "launcher"
];

_holder setVariable ["X5_HolsterWeapons_Holder", true, true];

/*
    This is the important part of the original placement system.

    Instead of a fixed rotation, the holder follows the player's
    shoulder/spine geometry every frame.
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
            (
                (selectionPosition _unit "rightShoulder")
                vectorAdd [-0.10, -0.11, -0.05]
            )
            vectorFromTo
            (selectionPosition _unit "leftShoulder"),

            (selectionPosition _unit "spine3")
            vectorFromTo
            (selectionPosition _unit "launcher")
        ];
    }
];

_unit setVariable ["X5_HolsterWeapons_EachFrameEH", _eh];
_unit setVariable ["X5_HolsterWeapons_Holder", _holder];
_unit setVariable ["X5_HolsterWeapons_Weapon", _primaryWeapon];

/*
    Let Arma place the actual weapon model into Weapon_Empty.
    This is the same mechanism used by the original script.
*/
_man action ["PutWeapon", _holder, primaryWeapon _man];

private _timeout = diag_tickTime + 2;

waitUntil
{
    sleep 0.01;

    !isNull _holder
    && {count (weaponCargo _holder) > 0}
    && {((weaponCargo _holder) select 0) == _baseWeapon}
        || {diag_tickTime > _timeout}
};

detach _man;
deleteVehicle _man;

if (isNull _holder || {count (weaponCargo _holder) == 0}) exitWith
{
    removeMissionEventHandler ["EachFrame", _eh];

    _unit setVariable ["X5_HolsterWeapons_EachFrameEH", nil];
    _unit setVariable ["X5_HolsterWeapons_Holder", nil];
    _unit setVariable ["X5_HolsterWeapons_Weapon", nil];

    deleteVehicle _holder;
};

/*
    The visible copy is now on the player's back.
    Remove the real primary weapon from the player's inventory.
*/
_unit removeWeapon _baseWeapon;
