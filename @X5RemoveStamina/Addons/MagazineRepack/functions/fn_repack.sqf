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
    - Total ammunition is preserved.
*/

if (!hasInterface) exitWith {};
if (isNull player) exitWith {};
if (!alive player) exitWith {};

/*
    magazinesAmmoFull gives us:
    [magazineClass, ammo, isLoaded, magazineType, location, id, creator]

    We explicitly filter by location so weapon magazines are never
    included in the repack operation.
*/
private _allMags = magazinesAmmoFull [player, true];

private _partialMags = _allMags select
{
    private _class = _x select 0;
    private _ammo = _x select 1;
    private _loaded = _x select 2;
    private _location = _x select 4;

    private _capacity = getNumber
    (
        configFile
        >> "CfgMagazines"
        >> _class
        >> "count"
    );

    !_loaded
    && {_location in ["Uniform", "Vest", "Backpack"]}
    && {_capacity > 1}
    && {_ammo >= 0}
    && {_ammo < _capacity}
};

if (_partialMags isEqualTo []) exitWith
{
    hintSilent parseText
    "<t color='#FF3333' size='1.2' shadow='2' align='center'>NO PARTIAL MAGAZINES</t>";
};

/*
    Group partial magazines by exact classname.
    Only classes with at least two partial magazines are repacked.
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
    hintSilent parseText
    "<t color='#FF3333' size='1.2' shadow='2' align='center'>NOTHING TO REPACK</t>";
};

/*
    Calculate the final result for each magazine class before
    changing the player's inventory.

    Each result:
    [class, fullMagCount, remainingAmmo]
*/
private _results = [];

{
    private _class = _x;

    private _entries =
        _partialMags select
        {
            (_x select 0) isEqualTo _class
        };

    private _capacity = getNumber
    (
        configFile
        >> "CfgMagazines"
        >> _class
        >> "count"
    );

    private _totalAmmo = 0;

    {
        _totalAmmo = _totalAmmo + (_x select 1);
    } forEach _entries;

    private _fullMagCount = floor (_totalAmmo / _capacity);
    private _remainingAmmo = _totalAmmo mod _capacity;

    _results pushBack
    [
        _class,
        _fullMagCount,
        _remainingAmmo
    ];
} forEach _classes;

/*
    Snapshot every magazine in the three player containers.

    We remove only the partial magazines that are actually being
    repacked. Everything else is restored unchanged.
*/
private _containers =
[
    uniformContainer player,
    vestContainer player,
    backpackContainer player
];

_containers = _containers select {!isNull _x};

private _repackTargets = [];

{
    private _class = _x select 0;

    if !(_class in _repackTargets) then
    {
        _repackTargets pushBack _class;
    };
} forEach _classes;

{
    private _container = _x;
    private _originalMags = magazinesAmmoCargo _container;
    private _keepMags = [];

    {
        _x params ["_magClass", "_ammo"];

        private _isTargetPartial =
            (_magClass in _repackTargets)
            && {_ammo >= 0}
            && {
                _ammo <
                getNumber
                (
                    configFile
                    >> "CfgMagazines"
                    >> _magClass
                    >> "count"
                )
            };

        if (!_isTargetPartial) then
        {
            _keepMags pushBack [_magClass, _ammo];
        };
    } forEach _originalMags;

    /*
        Clear and rebuild the cargo.
        This is deliberately done before adding the repacked
        magazines, so the original partial magazines cannot remain
        and duplicate the result.
    */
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
} forEach _containers;

/*
    Create the consolidated magazines directly on the player.
    addMagazine [class, ammo] is used instead of addMagazines /
    addMagazineAmmoCargo for the new magazines so the exact ammo
    count is explicitly assigned to each resulting magazine.
*/
private _repackedMagazines = 0;
private _repackedTypes = 0;

{
    _x params
    [
        "_class",
        "_fullMagCount",
        "_remainingAmmo"
    ];

    for "_i" from 1 to _fullMagCount do
    {
        player addMagazine [_class, getNumber
        (
            configFile
            >> "CfgMagazines"
            >> _class
            >> "count"
        )];

        _repackedMagazines = _repackedMagazines + 1;
    };

    if (_remainingAmmo > 0) then
    {
        player addMagazine [_class, _remainingAmmo];
        _repackedMagazines = _repackedMagazines + 1;
    };

    _repackedTypes = _repackedTypes + 1;
} forEach _results;

if (_repackedTypes > 0) then
{
    hintSilent parseText format
    [
        "<t color='#FF3333' size='1.2' shadow='2' align='center'>MAGAZINES REPACKED</t><br/><t color='#FFFFFF' size='0.9' shadow='2' align='center'>%1 magazines created</t>",
        _repackedMagazines
    ];
}
else
{
    hintSilent parseText
    "<t color='#FF3333' size='1.2' shadow='2' align='center'>NOTHING TO REPACK</t>";
};
