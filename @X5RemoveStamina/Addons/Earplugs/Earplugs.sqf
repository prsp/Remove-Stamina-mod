/*
    X5 Earplugs
    Based on the original Earplugs.sqf
    Author: X5XFiRE

    Pause/Break (DIK 197):
    - Toggle earplugs on/off.
    - Fitted  -> volume 20%
    - Removed -> volume 100%
*/

if (!hasInterface) exitWith {};

waitUntil
{
    !isNull findDisplay 46
};

private _display = findDisplay 46;

private _oldHandler = missionNamespace getVariable ["X5_Earplugs_KeyDown", -1];
if (_oldHandler >= 0) then
{
    _display displayRemoveEventHandler ["KeyDown", _oldHandler];
};

missionNamespace setVariable ["X5_Earplugs_PlugState", 2];

private _plugsTakenHint =
    "<t color='#ff9d00' size='1.3' shadow='1' shadowColor='#000000' align='center'>*** Earplugs received ***</t>";

private _howtoHint =
    "<t size='1' shadow='1' shadowColor='#000000' align='center'>[Pause/Break] key to Insert and Remove</t>";

hint parseText (_plugsTakenHint + "<br/>" + _howtoHint);

private _eh = _display displayAddEventHandler
[
    "KeyDown",
    {
        params ["_display", "_key"];

        if (_key != 197) exitWith {false};

        private _state = missionNamespace getVariable ["X5_Earplugs_PlugState", 2];

        switch (_state) do
        {
            case 1:
            {
                missionNamespace setVariable ["X5_Earplugs_PlugState", 2];
                2 fadeSound 1;
                player groupChat "EARPLUGS REMOVED";
            };

            case 2:
            {
                missionNamespace setVariable ["X5_Earplugs_PlugState", 1];
                2 fadeSound 0.2;
                player groupChat "EARPLUGS FITTED";
            };
        };

        true
    }
];

missionNamespace setVariable ["X5_Earplugs_KeyDown", _eh];