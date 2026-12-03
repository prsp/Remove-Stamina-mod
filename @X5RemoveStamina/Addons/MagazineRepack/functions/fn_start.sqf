/*
    X5 Magazine Repack
    ACE3-inspired standalone magazine repack.

    Repack flow:
    - Detect partial magazines with magazinesAmmoFull.
    - Temporarily unload a loaded partial magazine.
    - Preserve all full magazines of the same class.
    - Repack only the partial magazines.
    - Rebuild the inventory for that magazine class.
    - Put a resulting magazine back into the selected weapon.

    No center-screen notifications.
*/

if (!hasInterface || {isNull player} || {!alive player}) exitWith {};
if (player getVariable ["X5_MagazineRepack_Busy", false]) exitWith {};

private _unit = player;
private _selectedWeapon = currentWeapon _unit;

private _eligibleClasses = [_unit] call X5MagazineRepack_fnc_canRepack;

if (_eligibleClasses isEqualTo []) exitWith {};

_unit setVariable ["X5_MagazineRepack_Busy", true];

[
    _unit,
    _eligibleClasses,
    _selectedWeapon
] spawn
{
    params ["_unit", "_classes", "_selectedWeapon"];

    private _interrupted = false;
    private _selectedWeaponWasRepacked = false;
    private _selectedMagazineClass = "";

    {
        if (!alive _unit || {!local _unit}) exitWith
        {
            _interrupted = true;
        };

        private _class = _x;
        private _cfg = configFile >> "CfgMagazines" >> _class;
        private _capacity = getNumber (_cfg >> "count");

        /*
            Snapshot partial magazines BEFORE touching anything.
            magazinesAmmoFull includes the currently loaded magazine.
        */
        private _partialSnapshot = (magazinesAmmoFull _unit) select
        {
            (_x select 0) isEqualTo _class
            && {(_x select 1) > 0}
            && {(_x select 1) < _capacity}
        };

        if (count _partialSnapshot < 2) then
        {
            continue;
        };

        private _partialAmmo = _partialSnapshot apply {_x select 1};
        private _partialTotal = 0;

        {
            _partialTotal = _partialTotal + _x;
        } forEach _partialAmmo;

        /*
            Keep the loaded magazine state separate so we know whether
            the magazine currently in the selected weapon was repacked.
        */
        private _loadedPartialFound = false;

        {
            _x params ["_magClass", "_ammo", "_loaded", "_type"];

            if (_loaded && {_magClass isEqualTo _class}) then
            {
                switch (_type) do
                {
                    case 1:
                    {
                        _unit removePrimaryWeaponItem _class;
                        _loadedPartialFound = true;
                    };

                    case 2:
                    {
                        _unit removeHandgunItem _class;
                        _loadedPartialFound = true;
                    };

                    case 4:
                    {
                        _unit removeSecondaryWeaponItem _class;
                        _loadedPartialFound = true;
                    };
                };

                if (_loadedPartialFound) then
                {
                    _unit addMagazine [_class, _ammo];

                    if (_selectedWeapon isEqualTo currentWeapon _unit) then
                    {
                        _selectedWeaponWasRepacked = true;
                        _selectedMagazineClass = _class;
                    };
                };
            };
        } forEach _partialSnapshot;

        if (_interrupted) exitWith {};

        /*
            After unloading, collect ALL inventory magazines of this class.
            This includes full magazines. We rebuild the whole class so
            removeMagazine can never accidentally destroy a full magazine
            while trying to remove a partial one.
        */
        private _allInventory = (magazinesAmmo _unit) select
        {
            (_x select 0) isEqualTo _class
        };

        private _inventoryPartial = _allInventory select
        {
            (_x select 1) > 0
            && {(_x select 1) < _capacity}
        };

        /*
            The loaded partial magazine must now be present in inventory.
            The number of partial magazines should match the original
            snapshot exactly.
        */
        if (count _inventoryPartial < count _partialSnapshot) then
        {
            _interrupted = true;
        }
        else
        {
            /*
                Simulate only the partial magazines.
                Full magazines are preserved unchanged.
            */
            private _finalPartial = [_capacity, _partialAmmo] call X5MagazineRepack_fnc_simulate;

            if (_finalPartial isEqualTo []) then
            {
                _interrupted = true;
            }
            else
            {
                private _simulatedTotal = 0;

                {
                    _simulatedTotal = _simulatedTotal + _x;
                } forEach _finalPartial;

                if (_simulatedTotal != _partialTotal) then
                {
                    _interrupted = true;
                }
                else
                {
                    /*
                        Remove every inventory magazine of this class.
                        Full magazines are re-created immediately below,
                        so their ammo is preserved exactly.
                    */
                    {
                        _unit removeMagazine _class;
                    } forEach _allInventory;

                    /*
                        Restore all original full magazines.
                    */
                    {
                        if ((_x select 1) isEqualTo _capacity) then
                        {
                            _unit addMagazine [_class, _capacity];
                        };
                    } forEach _allInventory;

                    /*
                        Add the repacked partial result.
                    */
                    {
                        _unit addMagazine [_class, _x];
                    } forEach _finalPartial;

                    /*
                        Verify the total ammo for this magazine class.
                    */
                    private _expectedClassTotal = 0;

                    {
                        _expectedClassTotal = _expectedClassTotal + (_x select 1);
                    } forEach _allInventory;

                    private _actualClassTotal = 0;

                    {
                        _actualClassTotal = _actualClassTotal + (_x select 1);
                    } forEach
                    (
                        (magazinesAmmo _unit) select
                        {
                            (_x select 0) isEqualTo _class
                        }
                    );

                    if (_actualClassTotal != _expectedClassTotal) then
                    {
                        _interrupted = true;
                    };
                };
            };
        };

        if (_interrupted) exitWith {};

        /*
            ACE3-style interaction animation.
            Play it after eligibility is confirmed and before the
            inventory operation starts.
        */
        _unit playActionNow "Gear";

        uiSleep 0.05;

    } forEach _classes;

    /*
        Restore the selected weapon magazine only if the loaded
        magazine participated in the repack.
    */
    if (
        !_interrupted
        && {_selectedWeaponWasRepacked}
        && {_selectedWeapon != ""}
        && {_selectedMagazineClass != ""}
    ) then
    {
        if (_selectedWeapon isEqualTo primaryWeapon _unit) then
        {
            _unit addPrimaryWeaponItem _selectedMagazineClass;
        }
        else
        {
            if (_selectedWeapon isEqualTo handgunWeapon _unit) then
            {
                _unit addHandgunItem _selectedMagazineClass;
            }
            else
            {
                if (_selectedWeapon isEqualTo secondaryWeapon _unit) then
                {
                    _unit addSecondaryWeaponItem _selectedMagazineClass;
                };
            };
        };

        reload _unit;
    };

    _unit setVariable ["X5_MagazineRepack_Busy", false];
};
