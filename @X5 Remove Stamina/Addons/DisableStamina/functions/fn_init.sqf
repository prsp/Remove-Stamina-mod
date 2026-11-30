/*
    X5 Remove Stamina
    Author: X5XFiRE

    Standalone - no CBA dependency.

    Purpose:
    - Apply configurable stamina, fatigue and aim stability settings.
    - Apply selected settings to AI teammates in the player's group.
    - Re-apply selected settings after Respawn.
    - Apply selected settings to AI that join the group later.
    - Provide an in-game standalone settings dialog.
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

    if (missionNamespace getVariable ["X5_RemoveStamina_AffectAI", true]) then
    {
        {
            [_x] call _applyToLocalUnit;
        } forEach (units _group);
    };

    if (
        missionNamespace getVariable ["X5_RemoveStamina_AffectAI", true]
        && {isNil {_group getVariable "X5_RemoveStamina_UnitJoinedEH"}}
    ) then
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
};

private _addSettingsAction =
{
    private _oldAction = player getVariable ["X5_RemoveStamina_SettingsAction", -1];

    if (_oldAction >= 0) then
    {
        player removeAction _oldAction;
    };

    private _action = player addAction
    [
        "<t color='#FF3333' shadow='2'>X5 Remove Stamina Settings</t>",
        {
            [] call X5_fnc_openSettings;
        },
        nil,
        10,
        false,
        true,
        "User1",
        "true"
    ];

    player setVariable ["X5_RemoveStamina_SettingsAction", _action];
};

[player] call _applyToLocalUnit;
call _applyToCurrentGroup;
call _addSettingsAction;

player addEventHandler
[
    "Respawn",
    {
        params ["_unit"];

        if (missionNamespace getVariable ["X5_RemoveStamina_ReapplyOnRespawn", true]) then
        {
            [_unit] call X5_fnc_disableUnit;

            if (missionNamespace getVariable ["X5_RemoveStamina_AffectAI", true]) then
            {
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
            };
        };

        private _oldAction = _unit getVariable ["X5_RemoveStamina_SettingsAction", -1];

        if (_oldAction >= 0) then
        {
            _unit removeAction _oldAction;
        };

        private _action = _unit addAction
        [
            "<t color='#FF3333' shadow='2'>X5 Remove Stamina Settings</t>",
            {
                [] call X5_fnc_openSettings;
            },
            nil,
            10,
            false,
            true,
            "User1",
            "true"
        ];

        _unit setVariable ["X5_RemoveStamina_SettingsAction", _action];
    }
];
