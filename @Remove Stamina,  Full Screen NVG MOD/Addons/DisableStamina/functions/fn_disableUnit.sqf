/*
    X5 Remove Stamina
    Author: X5XFiRE

    Disables stamina, fatigue and aim sway for a local unit.
*/

params ["_unit"];

if (isNull _unit) exitWith {};
if (!local _unit) exitWith {};

_unit enableStamina false;
_unit enableFatigue false;
_unit setFatigue 0;
_unit setCustomAimCoef 0;
