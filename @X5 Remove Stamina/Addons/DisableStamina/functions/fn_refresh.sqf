/*
    X5 Remove Stamina
    Author: X5XFiRE

    Re-applies the current X5 settings to the player and group AI.
    When Affect AI is disabled, AI settings are restored to normal.
*/

if (!hasInterface) exitWith {};
if (isNull player) exitWith {};

[player] call X5_fnc_disableUnit;

private _group = group player;
private _affectAI = missionNamespace getVariable ["X5_RemoveStamina_AffectAI", true];

if (_affectAI) then
{
    {
        if (local _x) then
        {
            [_x] call X5_fnc_disableUnit;
        };
    } forEach (units _group);

    if (isNil {_group getVariable "X5_RemoveStamina_UnitJoinedEH"}) then
    {
        private _eh = _group addEventHandler
        [
            "UnitJoined",
            {
                params ["_group", "_newUnit"];

                if (
                    missionNamespace getVariable ["X5_RemoveStamina_AffectAI", true]
                    && {local _newUnit}
                ) then
                {
                    [_newUnit] call X5_fnc_disableUnit;
                };
            }
        ];

        _group setVariable ["X5_RemoveStamina_UnitJoinedEH", _eh];
    };
}
else
{
    {
        if (local _x) then
        {
            [_x] call X5_fnc_disableUnit;
        };
    } forEach (units _group);

    private _eh = _group getVariable ["X5_RemoveStamina_UnitJoinedEH", nil];

    if (!isNil "_eh") then
    {
        _group removeEventHandler ["UnitJoined", _eh];
        _group setVariable ["X5_RemoveStamina_UnitJoinedEH", nil];
    };
};
