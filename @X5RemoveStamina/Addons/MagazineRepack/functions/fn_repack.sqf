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
            Count how many partial magazines were removed from each
            container. These slots become available for the repacked
            magazines.
        */
        private _freeSlots = [];

        {
            private _container = _x select 3;
            private _index = _freeSlots findIf
            {
                (_x select 0) isEqualTo _container
            };

            if (_index < 0) then
            {
                _freeSlots pushBack [_container, 1];
            }
            else
            {
                (_freeSlots select _index) set
                [
                    1,
                    ((_freeSlots select _index) select 1) + 1
                ];
            };
        } forEach _entries;

        /*
            Get the unique containers affected by this magazine class.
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
            Rebuild only the magazine cargo of affected containers.
            This avoids relying on negative addMagazineAmmoCargo, which
            can leave the original partial magazine in place and cause
            duplication.
        */
        {
            private _container = _x;
            private _originalMags = magazinesAmmoCargo _container;

            private _remainingMags = _originalMags select
            {
                private _magClass = _x select 0;
                private _magAmmo = _x select 1;

                if (_magClass isNotEqualTo _class) exitWith {true};

                !(
                    (_magAmmo >= 0)
                    && {_magAmmo < _capacity}
                )
            };

            clearMagazineCargo _container;

            {
                _x params ["_magClass", "_ammo"];
                _container addMagazineAmmoCargo [_magClass, _ammo, 1];
            } forEach _remainingMags;
        } forEach _affectedContainers;

        /*
            Put the consolidated magazines back into the slots that were
            freed by the partial magazines.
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

        {
            _x params ["_magClass", "_ammo"];

            private _placed = false;

            for "_i" from 0 to ((count _freeSlots) - 1) do
            {
                private _slotInfo = _freeSlots select _i;
                private _container = _slotInfo select 0;
                private _slotsAvailable = _slotInfo select 1;

                if (_slotsAvailable > 0) then
                {
                    _container addMagazineAmmoCargo [_magClass, _ammo, 1];

                    _slotInfo set [1, _slotsAvailable - 1];
                    _placed = true;

                    break;
                };
            };

            /*
                This should never happen because the number of output
                magazines can never exceed the number of partial
                magazines removed.
            */
        } forEach _outputMags;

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
