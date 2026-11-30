/*
    X5 Holster Weapons
    Stores the current primary weapon and places a weapon holder on the back.
*/

params ["_unit"];

if (isNull _unit) exitWith {};
if (!local _unit) exitWith {};
if (vehicle _unit != _unit) exitWith {};
if (primaryWeapon _unit == "") exitWith {};
if (!isNil {_unit getVariable "X5_HolsterWeapons_Weapon"}) exitWith {};

private _weaponItems = weaponsItems _unit;
private _primaryData = _weaponItems select {
    (_x select 0) == (primaryWeapon _unit)
};

if (_primaryData isEqualTo []) exitWith {};
_primaryData = _primaryData select 0;

private _weapon = _primaryData select 0;

_unit setVariable ["X5_HolsterWeapons_Weapon", _primaryData];

private _holder = "Weapon_Empty" createVehicle (getPosATL _unit);
_holder attachTo [_unit, [0.05, -0.03, -0.03], "launcher"];
_holder setVariable ["X5_HolsterWeapons_Holder", true, true];

_unit setVariable ["X5_HolsterWeapons_Holder", _holder];

_unit removeWeapon _weapon;

private _man = createAgent ["VirtualMan_F", (_unit modelToWorld [0, -2, 0]), [], 0, "NONE"];
_man attachTo [_unit, [0, 0, 10], "pelvis"];
_man setAnimSpeedCoef 100;
_man allowDamage false;
_man addWeapon _weapon;
removeAllPrimaryWeaponItems _man;

for "_i" from 1 to ((count _primaryData) - 1) do
{
    _man addWeaponItem [_weapon, _primaryData select _i];
};

_man action ["PutWeapon", _holder, _weapon];

[_man] spawn
{
    params ["_man"];
    sleep 0.1;
    detach _man;
    deleteVehicle _man;
};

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
            (((_unit selectionPosition "rightShoulder") vectorAdd [-0.10, -0.11, -0.05]) vectorFromTo (_unit selectionPosition "leftshoulder")),
            ((_unit selectionPosition "spine3") vectorFromTo (_unit selectionPosition "launcher"))
        ];
    }
];

_unit setVariable ["X5_HolsterWeapons_EachFrameEH", _eh];