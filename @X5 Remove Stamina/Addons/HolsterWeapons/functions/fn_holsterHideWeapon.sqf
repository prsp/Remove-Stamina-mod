/*
    X5 Holster Weapons
    Hides the currently selected weapon without storing it on the back.
*/

params ["_unit"];

if (isNull _unit) exitWith {};
if (!local _unit) exitWith {};
if (vehicle _unit != _unit) exitWith {};
if (currentWeapon _unit == "") exitWith {};
if (currentWeapon _unit == binocular _unit) exitWith {};

_unit action ["switchWeapon", _unit, _unit, -1];