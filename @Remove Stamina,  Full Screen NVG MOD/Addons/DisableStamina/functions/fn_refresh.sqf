/*
    X5 Remove Stamina
    Author: X5XFiRE

    Re-applies the current X5 settings to the player and affected AI.
*/

if (!hasInterface) exitWith {};
if (isNull player) exitWith {};

[player] call X5_fnc_disableUnit;

if (missionNamespace getVariable ["X5_RemoveStamina_AffectAI", true]) then
{
    {
        if (local _x) then
        {
            [_x] call X5_fnc_disableUnit;
        };
    } forEach (units group player);
};
