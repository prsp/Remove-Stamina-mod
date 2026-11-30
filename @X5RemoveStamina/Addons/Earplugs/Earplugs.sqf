/*
    X5 Earplugs v2
    Based on VAS Earplugs v2.0 by MykeyRM [AW]
    Adapted for X5 Remove Stamina by X5XFiRE.

    Pause/Break (DIK 197):
    - Toggle earplugs on/off.
    - Fitted  -> configurable volume.
    - Removed -> volume 100%.

    Notes:
    - Standalone. No CBA dependency.
    - Uses X5-specific namespace variables to avoid conflicts with other mods.
    - Prevents duplicate KeyDown handlers when the script is initialized again.
    - Volume, fade duration and notifications are configurable from X5 Settings.
    - Notifications automatically hide after 2 seconds.
*/

if (!hasInterface) exitWith {};

waitUntil
{
    !isNull player
    && {!isNull findDisplay 46}
};

private _display = findDisplay 46;

/*
    Read current settings.
    Defaults match the original VAS behavior.
*/
private _earplugVolume = missionNamespace getVariable ["X5_Earplugs_Volume", 0.20];
private _fadeDuration = missionNamespace getVariable ["X5_Earplugs_FadeDuration", 2];
private _showNotifications = missionNamespace getVariable ["X5_Earplugs_ShowNotifications", true];

/*
    Remove a previous handler if one exists.
*/
private _oldHandler = missionNamespace getVariable ["X5_Earplugs_KeyDown", -1];

if (_oldHandler >= 0) then
{
    _display displayRemoveEventHandler ["KeyDown", _oldHandler];
};

/*
    Earplugs start removed, matching the original VAS script.
*/
missionNamespace setVariable ["X5_Earplugs_PlugState", 2];

/*
    Initial notification.
*/
if (_showNotifications) then
{
    private _plugsTakenHint =
        "<t color='#ff9d00' size='1.3' shadow='1' shadowColor='#000000' align='center'>*** EARPLUGS RECEIVED ***</t>";

    private _howtoHint =
        "<t size='1' shadow='1' shadowColor='#000000' align='center'>[PAUSE/BREAK] - INSERT / REMOVE</t>";

    hint parseText (_plugsTakenHint + "<br/>" + _howtoHint);

    private _hintToken = (missionNamespace getVariable ["X5_Earplugs_HintToken", 0]) + 1;
    missionNamespace setVariable ["X5_Earplugs_HintToken", _hintToken];

    [_hintToken] spawn
    {
        params ["_token"];

        sleep 4;

        if ((missionNamespace getVariable ["X5_Earplugs_HintToken", 0]) isEqualTo _token) then
        {
            hintSilent "";
        };
    };
};

/*
    Toggle Earplugs.
*/
private _eh = _display displayAddEventHandler
[
    "KeyDown",
    {
        params ["_display", "_key"];

        if (_key != 197) exitWith {false};

        private _state = missionNamespace getVariable ["X5_Earplugs_PlugState", 2];
        private _volume = missionNamespace getVariable ["X5_Earplugs_Volume", 0.20];
        private _fade = missionNamespace getVariable ["X5_Earplugs_FadeDuration", 2];
        private _showNotifications = missionNamespace getVariable ["X5_Earplugs_ShowNotifications", true];

        switch (_state) do
        {
            case 1:
            {
                missionNamespace setVariable ["X5_Earplugs_PlugState", 2];

                _fade fadeSound 1;

                if (_showNotifications) then
                {
                    hintSilent parseText
                    "<t color='#ff9d00' size='1.2' shadow='1' shadowColor='#000000' align='center'>EARPLUGS REMOVED</t>";

                    private _hintToken = (missionNamespace getVariable ["X5_Earplugs_HintToken", 0]) + 1;
                    missionNamespace setVariable ["X5_Earplugs_HintToken", _hintToken];

                    [_hintToken] spawn
                    {
                        params ["_token"];

                        sleep 2;

                        if ((missionNamespace getVariable ["X5_Earplugs_HintToken", 0]) isEqualTo _token) then
                        {
                            hintSilent "";
                        };
                    };
                };
            };

            case 2:
            {
                missionNamespace setVariable ["X5_Earplugs_PlugState", 1];

                _fade fadeSound _volume;

                if (_showNotifications) then
                {
                    hintSilent parseText
                    "<t color='#ff9d00' size='1.2' shadow='1' shadowColor='#000000' align='center'>EARPLUGS FITTED</t>";

                    private _hintToken = (missionNamespace getVariable ["X5_Earplugs_HintToken", 0]) + 1;
                    missionNamespace setVariable ["X5_Earplugs_HintToken", _hintToken];

                    [_hintToken] spawn
                    {
                        params ["_token"];

                        sleep 2;

                        if ((missionNamespace getVariable ["X5_Earplugs_HintToken", 0]) isEqualTo _token) then
                        {
                            hintSilent "";
                        };
                    };
                };
            };

            default
            {
                missionNamespace setVariable ["X5_Earplugs_PlugState", 2];
                _fade fadeSound 1;
            };
        };

        true
    }
];

missionNamespace setVariable ["X5_Earplugs_KeyDown", _eh];
