/*
    X5 Magazine Repack
    Author: X5XFiRE

    ACE3-inspired standalone repack workflow.

    Repack rules:
    - Player only.
    - Uniform / Vest / Backpack magazines only.
    - Loaded weapon magazines are never touched.
    - Exact same magazine classname only.
    - Partial magazines only.
    - Full magazines are preserved.
    - Total ammunition is preserved.
    - No CBA / ACE3 dependency.
*/

if (!hasInterface) exitWith {};
if (isNull player) exitWith {};
if (!alive player) exitWith {};

/*
    Build a snapshot from magazinesAmmoFull.

    Entry format:
    [class, ammo, loaded, type, location]

    We intentionally use the inventory location instead of relying
    only on container enumeration. This gives us one authoritative
    source for the magazines being considered.
*/
private _inventoryMags = magazinesAmmoFull player select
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
    && {_ammo > 0}
    && {_ammo < _capacity}
};

/*
    Group partial magazines by classname.
*/
private _groups = [];

{
    private _class = _x select 0;
    private _index = _groups findIf
    {
        (_x select 0) isEqualTo _class
    };

    if (_index < 0) then
    {
        _groups pushBack [_class, [_x]];
    }
    else
    {
        (_groups select _index select 1) pushBack _x;
    };
} forEach _inventoryMags;

/*
    Keep only magazine types with 2+ partial magazines.
*/
_groups = _groups select
{
    count (_x select 1) >= 2
};

if (_groups isEqualTo []) exitWith
{
    hintSilent parseText
    "<t color='#FF3333' size='1.2' shadow='2' align='center'>NOTHING TO REPACK</t>";
};

/*
    Calculate the desired final state BEFORE changing inventory.

    Each result:
    [class, capacity, totalAmmo, outputAmmoArray]

    outputAmmoArray contains the exact ammo value for each
    resulting magazine.
*/
private _results = [];

{
    private _class = _x select 0;
    private _entries = _x select 1;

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

    private _outputAmmo = [];

    while {_totalAmmo >= _capacity} do
    {
        _outputAmmo pushBack _capacity;
        _totalAmmo = _totalAmmo - _capacity;
    };

    if (_totalAmmo > 0) then
    {
        _outputAmmo pushBack _totalAmmo;
    };

    _results pushBack
    [
        _class,
        _capacity,
        (_entries apply {_x select 1}) call BIS_fnc_greatestNum,
        _outputAmmo
    ];
} forEach _groups;

/*
    Before changing anything, calculate the amount of ammo that
    is going to be replaced for each magazine type.
*/
private _repackClasses = _groups apply {_x select 0};

/*
    Rebuild only the affected inventory magazines.

    This follows the important ACE3 principle:
    calculate first, then remove the inventory magazines being
    repacked, then add the calculated result.

    We do NOT use negative addMagazineAmmoCargo.
*/
{
    private _container = _x;

    if (!isNull _container) then
    {
        private _original = magazinesAmmoCargo _container;
        private _keep = [];

        {
            _x params ["_class", "_ammo"];

            private _capacity = getNumber
            (
                configFile
                >> "CfgMagazines"
                >> _class
                >> "count"
            );

            private _isAffectedPartial =
                (_class in _repackClasses)
                && {_ammo > 0}
                && {_ammo < _capacity};

            if (!_isAffectedPartial) then
            {
                _keep pushBack [_class, _ammo];
            };
        } forEach _original;

        clearMagazineCargo _container;

        {
            _x params ["_class", "_ammo"];

            _container addMagazineAmmoCargo
            [
                _class,
                _ammo,
                1
            ];
        } forEach _keep;
    };
} forEach
[
    uniformContainer player,
    vestContainer player,
    backpackContainer player
];

/*
    Add exactly the magazines calculated above.

    The ammo values are explicit, so a remaining partial magazine
    cannot accidentally become a 1-round magazine per source entry.
*/
private _createdCount = 0;
private _repackedTypes = 0;

{
    private _class = _x select 0;
    private _outputAmmo = _x select 3;

    {
        player addMagazine [_class, _x];
        _createdCount = _createdCount + 1;
    } forEach _outputAmmo;

    _repackedTypes = _repackedTypes + 1;
} forEach _results;

/*
    Final sanity check:
    compare total ammo for every repacked classname before and after.
*/
private _verificationFailed = false;

{
    private _class = _x select 0;
    private _expectedTotal = 0;

    {
        _expectedTotal = _expectedTotal + (_x select 1);
    } forEach (_x select 1);

    private _actualTotal = 0;

    {
        if ((_x select 0) isEqualTo _class) then
        {
            _actualTotal = _actualTotal + (_x select 1);
        };
    } forEach magazinesAmmoFull player;

    if (_actualTotal != _expectedTotal) then
    {
        _verificationFailed = true;
    };
} forEach _groups;

if (_verificationFailed) then
{
    hintSilent parseText
    "<t color='#FF3333' size='1.2' shadow='2' align='center'>REPACK VERIFICATION FAILED</t><br/><t color='#FFFFFF' size='0.9' shadow='2' align='center'>Inventory was changed unexpectedly.</t>";
}
else
{
    hintSilent parseText format
    [
        "<t color='#FF3333' size='1.2' shadow='2' align='center'>MAGAZINES REPACKED</t><br/><t color='#FFFFFF' size='0.9' shadow='2' align='center'>%1 magazines created</t>",
        _createdCount
    ];
};
