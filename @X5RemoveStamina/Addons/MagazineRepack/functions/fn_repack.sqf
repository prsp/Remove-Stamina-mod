/*
    X5 Magazine Repack
    Author: X5XFiRE

    Repack rules:
    - Player only.
    - Uniform / Vest / Backpack magazines only.
    - Loaded weapon magazines are never touched.
    - Only exact same magazine classnames are combined.
    - Only partial magazines are repacked.
    - Full magazines are preserved.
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

/*
    Collect partial magazines from cargo.
    Each entry:
    [magazineClass, ammo, capacity, container]
*/
private _partialMags = [];

{
    private _container = _x;

    {
        _x params ["_magClass", "_ammo"];

        private _capacity = getNumber
        (
            configFile
            >> "CfgMagazines"
            >> _magClass
            >> "count"
        );

        if (
            _capacity > 1
            && {_ammo >= 0}
            && {_ammo < _capacity}
        ) then
        {
            _partialMags pushBack
            [
                _magClass,
                _ammo,
                _capacity,
                _container
            ];
        };
    } forEach magazinesAmmoCargo _container;
} forEach _containers;

if (_partialMags isEqualTo []) exitWith
{
    hintSilent parseText "<t color='#FF3333' size='1.2' shadow='2' align='center'>NO PARTIAL MAGAZINES</t>";
};

/*
    Build a list of magazine classes that have at least
    two partial magazines available for repacking.
*/
private _classes = [];

{
    private _class = _x select 0;

    if !(_class in _classes) then
    {
        private _count = count
        (
            _partialMags select
            {
                (_x select 0) isEqualTo _class
            }
        );

        if (_count >= 2) then
        {
            _classes pushBack _class;
        };
    };
} forEach _partialMags;

if (_classes isEqualTo []) exitWith
{
    hintSilent parseText "<t color='#FF3333' size='1.2' shadow='2' align='center'>NOTHING TO REPACK</t>";
};

private _repackedMagazines = 0;
private _repackedTypes = 0;

{
    private _class = _x;

    private _entries =
        _partialMags select
        {
            (_x select 0) isEqualTo _class
        };

    private _capacity = _entries select 0 select 2;
    private _totalAmmo = 0;

    /*
        Same principle as the reference script:
        combine all ammo from the selected partial magazines first.
    */
    {
        _totalAmmo = _totalAmmo + (_x select 1);
    } forEach _entries;

    private _fullMags = floor (_totalAmmo / _capacity);
    private _remainingAmmo = _totalAmmo mod _capacity;

    /*
        Find every container that contains a partial magazine
        of this exact class.
    */
    private _affectedContainers = [];

    {
        private _container = _x select 3;

        if !(_container in _affectedContainers) then
        {
            _affectedContainers pushBack _container;
        };
    } forEach _entries;

    /*
        Rebuild each affected container's magazine cargo.
        This removes the original partial magazines without using
        negative addMagazineAmmoCargo, which was causing duplication.
    */
    {
        private _container = _x;
        private _originalMags = magazinesAmmoCargo _container;
        private _keepMags = [];

        {
            _x params ["_magClass", "_ammo"];

            private _isTargetPartial =
                (_magClass isEqualTo _class)
                && {_ammo >= 0}
                && {_ammo < _capacity};

            if (!_isTargetPartial) then
            {
                _keepMags pushBack [_magClass, _ammo];
            };
        } forEach _originalMags;

        clearMagazineCargo _container;

        {
            _x params ["_magClass", "_ammo"];
            _container addMagazineAmmoCargo
            [
                _magClass,
                _ammo,
                1
            ];
        } forEach _keepMags;
    } forEach _affectedContainers;

    /*
        Add the consolidated result back to the player's
        available magazine cargo.

        Number of output magazines can never exceed the number
        of partial magazines that were removed.
    */
    private _outputMags = [];

    for "_i" from 1 to _fullMags do
    {
        _outputMags pushBack [_class, _capacity];
    };

    if (_remainingAmmo > 0) then
    {
        _outputMags pushBack [_class, _remainingAmmo];
    };

    private _targetContainer = _affectedContainers select 0;

    {
        _x params ["_magClass", "_ammo"];

        _targetContainer addMagazineAmmoCargo
        [
            _magClass,
            _ammo,
            1
        ];
    } forEach _outputMags;

    _repackedMagazines = _repackedMagazines + (count _entries);
    _repackedTypes = _repackedTypes + 1;
} forEach _classes;

if (_repackedTypes > 0) then
{
    hintSilent parseText format
    [
        "<t color='#FF3333' size='1.2' shadow='2' align='center'>MAGAZINES REPACKED</t><br/><t color='#FFFFFF' size='0.9' shadow='2' align='center'>%1 magazines consolidated</t>",
        _repackedMagazines
    ];
}
else
{
    hintSilent parseText "<t color='#FF3333' size='1.2' shadow='2' align='center'>NOTHING TO REPACK</t>";
};
