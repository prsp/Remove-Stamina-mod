/*
    X5 Remove Stamina
    Author: X5XFiRE

    Applies the currently selected X5 settings to a local unit.
*/

params ["_unit"];

if (isNull _unit) exitWith {};
if (!local _unit) exitWith {};

if (missionNamespace getVariable ["X5_RemoveStamina_RemoveStamina", true]) then
{
    _unit enableStamina false;
}
else
{
    _unit enableStamina true;
};

if (missionNamespace getVariable ["X5_RemoveStamina_RemoveFatigue", true]) then
{
    _unit enableFatigue false;
    _unit setFatigue 0;
}
else
{
    _unit enableFatigue true;
};

if (missionNamespace getVariable ["X5_RemoveStamina_NoWeaponSway", true]) then
{
    _unit setCustomAimCoef 0;
}
else
{
    _unit setCustomAimCoef 1;
};
