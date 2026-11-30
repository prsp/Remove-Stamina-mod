/*
    X5 Holster Weapons
    Cleans up all holder objects and event handlers.
*/

params ["_unit"];

if (isNull _unit) exitWith {};

private _eh = _unit getVariable ["X5_HolsterWeapons_EachFrameEH", -1];

if (_eh >= 0) then
{
    removeMissionEventHandler ["EachFrame", _eh];
};

private _slots = _unit getVariable ["X5_HolsterWeapons_Slots", []];

{
    private _holder = _x select 1;

    if (!isNull _holder) then
    {
        detach _holder;
        _holder setVariable ["X5_HolsterWeapons_Holder", nil, true];
        deleteVehicle _holder;
    };
} forEach _slots;

_unit setVariable ["X5_HolsterWeapons_Slots", nil];
_unit setVariable ["X5_HolsterWeapons_EachFrameEH", nil];
