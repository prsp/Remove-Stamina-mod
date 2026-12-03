/*
    X5 Magazine Repack
    ACE3-style eligibility check.

    magazinesAmmoFull is intentionally used here because it includes
    magazines currently loaded in weapons.
*/

params [["_unit", objNull, [objNull]]];

if (isNull _unit || {!alive _unit}) exitWith {[]};

private _entries = magazinesAmmoFull _unit;
private _classes = [];

{
    _x params ["_class", "_ammo", "_loaded"];

    private _cfg = configFile >> "CfgMagazines" >> _class;
    private _capacity = getNumber (_cfg >> "count");
    private _disabled = getNumber (_cfg >> "X5_disableRepacking") isEqualTo 1;

    if (
        !_disabled
        && {_capacity > 1}
        && {_ammo > 0}
        && {_ammo < _capacity}
    ) then
    {
        if !(_class in _classes) then
        {
            _classes pushBack _class;
        };
    };
} forEach _entries;

_classes select
{
    private _class = _x;
    private _capacity = getNumber (configFile >> "CfgMagazines" >> _class >> "count");

    private _count = {
        (_x select 0) isEqualTo _class
        && {(_x select 1) > 0}
        && {(_x select 1) < _capacity}
    } count _entries;

    _count > 1
}
