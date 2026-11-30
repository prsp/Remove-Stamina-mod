/*
    X5 Holster Weapons
    Restores the primary weapon and its saved attachments/magazine state.
*/

params ["_unit"];

if (isNull _unit) exitWith {};
if (!local _unit) exitWith {};
if (vehicle _unit != _unit) exitWith {};

private _data = _unit getVariable ["X5_HolsterWeapons_Weapon", nil];
if (isNil "_data") exitWith {};

private _weapon = _data select 0;
private _holder = _unit getVariable ["X5_HolsterWeapons_Holder", objNull];

private _eh = _unit getVariable ["X5_HolsterWeapons_EachFrameEH", -1];
if (_eh >= 0) then
{
    removeMissionEventHandler ["EachFrame", _eh];
};

if (!isNull _holder) then
{
    detach _holder;
    deleteVehicle _holder;
};

_unit setVariable ["X5_HolsterWeapons_Holder", nil];
_unit setVariable ["X5_HolsterWeapons_EachFrameEH", nil];

_unit addWeapon _weapon;
removeAllPrimaryWeaponItems _unit;

for "_i" from 1 to ((count _data) - 1) do
{
    _unit addWeaponItem [_weapon, _data select _i];
};

_unit setVariable ["X5_HolsterWeapons_Weapon", nil];

if (primaryWeapon _unit != "") then
{
    _unit selectWeapon (primaryWeapon _unit);
};