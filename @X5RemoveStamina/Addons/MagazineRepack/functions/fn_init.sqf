/*
    X5 Magazine Repack
    Author: X5XFiRE

    Standalone - no CBA dependency.

    Default key:
    Shift + R

    R by itself remains the normal Arma 3 reload key.
*/

if (!hasInterface) exitWith {};

waitUntil
{
    !isNull player
    && {!isNull (findDisplay 46)}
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
        ) then
        {
            [] call X5MagazineRepack_fnc_repack;
            true
        }
        else
        {
            false
        };
    }
];

_display setVariable ["X5_MagazineRepack_KeyEH", _eh];
