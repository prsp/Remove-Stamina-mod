/*
    X5 Magazine Repack
    Checks whether the unit has at least two partial magazines
    of the same classname in inventory.

    Return: BOOL
*/

params [["_unit", objNull, [objNull]]];

if (isNull _unit || {!alive _unit}) exitWith {false};

private _magazineAmmo = magazinesAmmo _unit;
private _classes = [];

{
    _x params ["_class", "_ammo"];

    private _capacity = getNumber (configFile >> "CfgMagazines" >> _class >> "count");
    private _disabled = getNumber (configFile >> "CfgMagazines" >> _class >> "X5_disableRepacking") isEqualTo 1;

    if (!_disabled && {_capacity > 1} && {_ammo > 0} && {_ammo < _capacity}) then
    {
        if !(_class in _classes) then
        {
            _classes pushBack _class;
        };
    };
} forEach _magazineAmmo;

_classes select
{
    private _class = _x;
    {
        (_x select 0) isEqualTo _class
        && {(_x select 1) > 0}
        && {(_x select 1) < getNumber (configFile >> "CfgMagazines" >> _class >> "count")}
    } count _magazineAmmo > 1
};
