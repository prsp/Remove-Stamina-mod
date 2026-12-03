/*
    X5 Magazine Repack
    Author: X5XFiRE

    Repack rules:
    - Player only.
    - Only magazines in Uniform / Vest / Backpack are considered.
    - Loaded magazines are never touched.
    - Only magazines of the exact same classname are combined.
    - Only partial magazines are repacked.
    - Magazines with capacity <= 1 are ignored.
*/

if (!hasInterface) exitWith {};
if (isNull player) exitWith {};
if (!alive player) exitWith {};

private _containers =
[
    uniformContainer player,
    vestContainer player,
    backpackContainer player
];

_containers = _containers select {!isNull _x};

if (_containers isEqualTo []) exitWith
{
    hintSilent parseText "<t color='#FF3333' size='1.2' shadow='2' align='center'>NO MAGAZINES TO REPACK</t>";
};

private _partialMags = [];

{
    private _container = _x;

    {
        _x params ["_magClass", "_ammo"];

        private _capacity = getNumber (configFile >> "CfgMagazines" >> _magClass >> "count");

        if (
            _capacity > 1
            && {_ammo >= 0}
            && {_ammo < _capacity}
        ) then
        {
            _partialMags pushBack [_magClass, _ammo, _capacity, _container];
        };
    } forEach magazinesAmmoCargo _container;
} forEach _containers;

if (_partialMags isEqualTo []) exitWith
{
    hintSilent parseText "<t color='#FF3333' size='1.2' shadow='2' align='center'>NO PARTIAL MAGAZINES</t>";
};

private _classes = [];

{
    private _class = _x select 0;

    if !(_class in _classes) then
    {
        _classes pushBack _class;
    };
} forEach _partialMags;

private _repackedCount = 0;
private _repackedTypes = 0;

{
    private _class = _x;

    private _entries = _partialMags select
    {
        (_x select 0) isEqualTo _class
    };

    if (count _entries >= 2) then
    {
        private _capacity = _entries select 0 select 2;
        private _totalAmmo = 0;

        {
            _totalAmmo = _totalAmmo + (_x select 1);
        } forEach _entries;

        private _fullMags = floor (_totalAmmo / _capacity);
        private _remainingAmmo = _totalAmmo mod _capacity;

        /*
            Remove the exact partial magazines from their original
            containers. Negative addMagazineAmmoCargo is supported
            for removing magazines with a matching ammo count.
        */
        {
            private _container = _x select 3;
            private _ammo = _x select 1;

            _container addMagazineAmmoCargo [_class, _ammo, -1];
        } forEach _entries;

        /*
            Add the consolidated magazines back to the player's
            inventory. Because the source magazines were removed first,
            the resulting magazine count is never greater than before.
        */
        if (_fullMags > 0) then
        {
            player addMagazines [_class, _fullMags];
        };

        if (_remainingAmmo > 0) then
        {
            player addMagazine [_class, _remainingAmmo];
        };

        _repackedCount = _repackedCount + (count _entries);
        _repackedTypes = _repackedTypes + 1;
    };
} forEach _classes;

if (_repackedTypes > 0) then
{
    hintSilent parseText format
    [
        "<t color='#FF3333' size='1.2' shadow='2' align='center'>MAGAZINES REPACKED</t><br/><t color='#FFFFFF' size='0.9' shadow='2' align='center'>%1 magazines consolidated</t>",
        _repackedCount
    ];
}
else
{
    hintSilent parseText "<t color='#FF3333' size='1.2' shadow='2' align='center'>NOTHING TO REPACK</t>";
};
