/*
    X5 Holster Weapons
    Cleans up holder objects and event handlers.
*/

params ["_unit"];

if (isNull _unit) exitWith {};

private _eh = _unit getVariable ["X5_HolsterWeapons_EachFrameEH", -1];
if (_eh >= 0) then
{
    removeMissionEventHandler ["EachFrame", _eh];
};

private _holder = _unit getVariable ["X5_HolsterWeapons_Holder", objNull];
if (!isNull _holder) then
{
    detach _holder;
    _holder setVariable ["X5_HolsterWeapons_Holder", nil, true];
    deleteVehicle _holder;
};

_unit setVariable ["X5_HolsterWeapons_Holder", nil];
_unit setVariable ["X5_HolsterWeapons_EachFrameEH", nil];
_unit setVariable ["X5_HolsterWeapons_Weapon", nil];