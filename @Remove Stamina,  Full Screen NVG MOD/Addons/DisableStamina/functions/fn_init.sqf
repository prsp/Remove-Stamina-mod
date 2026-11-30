/*
    X5 Remove Stamina
    Author: X5XFiRE

    Standalone - no CBA dependency.

    Purpose:
    - Disable Stamina for the player.
    - Disable Fatigue for the player.
    - Disable Stamina/Fatigue for AI teammates in the player's group.
    - Reset current fatigue to zero.
    - Re-apply the settings after Respawn.
    - Apply the settings to AI that join the group later.
*/

if (!hasInterface) exitWith {};

waitUntil
{
    !isNull player
};

private _applyToLocalUnit =
{
    params ["_unit"];

    if (isNull _unit) exitWith {};
    if (!local _unit) exitWith {};

    [_unit] call X5_fnc_disableUnit;
};

private _applyToCurrentGroup =
{
    private _group = group player;

    {
        [_x] call _applyToLocalUnit;
    } forEach (units _group);

    if (isNil {_group getVariable "X5_RemoveStamina_UnitJoinedEH"}) then
    {
        private _eh = _group addEventHandler
        [
            "UnitJoined",
            {
                params ["_group", "_newUnit"];

                if (local _newUnit) then
                {
                    [_newUnit] call X5_fnc_disableUnit;
                };
            }
        ];

        _group setVariable ["X5_RemoveStamina_UnitJoinedEH", _eh];
    };
};

[player] call _applyToLocalUnit;
call _applyToCurrentGroup;

player addEventHandler
[
    "Respawn",
    {
        params ["_unit"];

        [_unit] call X5_fnc_disableUnit;

        private _group = group _unit;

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

                    if (local _newUnit) then
                    {
                        [_newUnit] call X5_fnc_disableUnit;
                    };
                }
            ];

            _group setVariable ["X5_RemoveStamina_UnitJoinedEH", _eh];
        };
    }
];
