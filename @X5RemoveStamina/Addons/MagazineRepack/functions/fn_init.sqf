/*
    X5 Magazine Repack
    Author: X5XFiRE

    ACE3-inspired standalone workflow.
    Shift + R starts repacking.
    R alone remains the normal reload key.
*/

if (!hasInterface) exitWith {};

[] spawn
{
    waitUntil
    {
        uiSleep 0.1;
        !isNull player && {!isNull (findDisplay 46)}
    };

    private _display = findDisplay 46;

    if (_display getVariable ["X5_MagazineRepack_KeyEH", -1] >= 0) exitWith {};

    private _eh = _display displayAddEventHandler
    [
        "KeyDown",
        {
            params ["_display", "_key", "_shift", "_ctrl", "_alt"];

            if (
                _key isEqualTo 19
                && {_shift}
                && {!_ctrl}
                && {!_alt}
                && {alive player}
                && {isNull (findDisplay 602)}
                && {!(player getVariable ["X5_MagazineRepack_Busy", false])}
            ) exitWith
            {
                [] call X5MagazineRepack_fnc_start;
                true
            };

            false
        }
    ];

    _display setVariable ["X5_MagazineRepack_KeyEH", _eh];
};
