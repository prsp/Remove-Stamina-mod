/*
    X5 Magazine Repack
    ACE3-inspired workflow.

    Important:
    magazinesAmmoFull includes loaded magazines.
    Partial loaded magazines are temporarily moved to inventory,
    exactly like ACE3 does, so the current 23/30 magazine can
    participate in the repack.

    After the repack, the selected weapon is reloaded from the
    resulting inventory.
*/

if (!hasInterface || {isNull player} || {!alive player}) exitWith {};
if (player getVariable ["X5_MagazineRepack_Busy", false]) exitWith {};

private _unit = player;
private _selectedWeapon = currentWeapon _unit;
private _selectedMuzzle = currentMuzzle _unit;

private _eligibleClasses = [_unit] call X5MagazineRepack_fnc_canRepack;

if (_eligibleClasses isEqualTo []) exitWith
{
    /*
        Nothing to repack uses the same temporary notification system
        as the completed/failed states, so it does not remain on screen.
    */
    cutText
    [
        parseText "<t color='#FF3333' size='1.1' shadow='2' align='center'>NOTHING TO REPACK</t>",
        "PLAIN DOWN",
        1.5,
        true
    ];
};

_unit setVariable ["X5_MagazineRepack_Busy", true];

[
    _unit,
    _eligibleClasses,
    _selectedWeapon,
    _selectedMuzzle
] spawn
{
    params ["_unit", "_classes", "_selectedWeapon", "_selectedMuzzle"];

    private _completed = 0;
    private _interrupted = false;
    private _selectedWeaponWasRepacked = false;
    private _selectedMagazineClass = "";

    {
        if (!alive _unit || {!local _unit}) exitWith {_interrupted = true};

        private _class = _x;
        private _capacity = getNumber (configFile >> "CfgMagazines" >> _class >> "count");

        /*
            Snapshot all partial magazines of this classname.
            This includes loaded magazines.
        */
        private _snapshot = (magazinesAmmoFull _unit) select
        {
            (_x select 0) isEqualTo _class
            && {(_x select 1) > 0}
            && {(_x select 1) < _capacity}
        };

        if (count _snapshot < 2) then {continue};

        private _startCounts = _snapshot apply {_x select 1};
        private _expectedTotal = 0;
        {_expectedTotal = _expectedTotal + _x} forEach _startCounts;

        /*
            ACE3-style repack animation.
            "Gear" is an inventory/gear interaction animation and does
            not perform a weapon reload by itself.
        */
        _unit playActionNow "Gear";

        /*
            Temporarily unload partial magazines from weapons.

            ACE3 uses the same principle: a loaded partial magazine
            must be moved into inventory before it can participate.
        */
        {
            _x params ["_magClass", "_ammo", "_loaded", "_type"];

            if (_loaded && {_magClass isEqualTo _class}) then
            {
                /*
                    These remove*WeaponItem commands do not return a
                    reliable boolean value. Do not assign their return
                    value to a variable.
                */
                private _removed = true;

                switch (_type) do
                {
                    case 1:
                    {
                        _unit removePrimaryWeaponItem _class;
                    };
                    case 2:
                    {
                        _unit removeHandgunItem _class;
                    };
                    case 4:
                    {
                        _unit removeSecondaryWeaponItem _class;
                    };
                    default
                    {
                        _removed = false;
                    };
                };

                if (_removed) then
                {
                    _unit addMagazine [_class, _ammo];

                    if (
                        _selectedWeapon isEqualTo (primaryWeapon _unit)
                        || {_selectedWeapon isEqualTo (handgunWeapon _unit)}
                        || {_selectedWeapon isEqualTo (secondaryWeapon _unit)}
                    ) then
                    {
                        if (_selectedWeapon isEqualTo currentWeapon _unit) then
                        {
                            _selectedWeaponWasRepacked = true;
                            _selectedMagazineClass = _class;
                        };
                    };
                }
                else
                {
                    _interrupted = true;
                };
            };
        } forEach _snapshot;

        if (_interrupted) exitWith {};

        /*
            Re-read the inventory after unloading.
            The partial magazines must now all be in inventory.
        */
        private _liveSnapshot = (magazinesAmmo _unit) select
        {
            (_x select 0) isEqualTo _class
            && {(_x select 1) > 0}
            && {(_x select 1) < _capacity}
        };

        private _liveCounts = _liveSnapshot apply {_x select 1};
        private _liveSorted = +_liveCounts;
        private _startSorted = +_startCounts;
        _liveSorted sort true;
        _startSorted sort true;

        if !(_liveSorted isEqualTo _startSorted) then
        {
            _interrupted = true;
        }
        else
        {
            private _finalCounts = [_capacity, _startCounts] call X5MagazineRepack_fnc_simulate;

            if (_finalCounts isEqualTo []) then
            {
                _interrupted = true;
            }
            else
            {
                private _simulatedTotal = 0;
                {_simulatedTotal = _simulatedTotal + _x} forEach _finalCounts;

                if (_simulatedTotal != _expectedTotal) then
                {
                    _interrupted = true;
                }
                else
                {
                    /*
                        Remove only the partial inventory magazines that
                        were part of this snapshot. Full magazines and
                        unrelated magazine classes are untouched.
                    */
                    private _removeCount = count _liveSnapshot;

                    for "_i" from 1 to _removeCount do
                    {
                        _unit removeMagazine _class;
                    };

                    /*
                        Create exactly the simulated final magazines.
                    */
                    {
                        _unit addMagazine [_class, _x];
                    } forEach _finalCounts;

                    private _after = (magazinesAmmo _unit) select
                    {
                        (_x select 0) isEqualTo _class
                    };

                    private _afterTotal = 0;
                    {_afterTotal = _afterTotal + (_x select 1)} forEach _after;

                    if (_afterTotal != _expectedTotal) then
                    {
                        _interrupted = true;
                    }
                    else
                    {
                        _completed = _completed + 1;
                    };
                };
            };
        };

        if (_interrupted) exitWith {};
        uiSleep 0.05;
    } forEach _classes;

    /*
        Put a resulting magazine back into the selected weapon.
        This is what makes a 23/30 current magazine become 30/30
        after repack instead of leaving the weapon empty.
    */
    if (!_interrupted && {_selectedWeaponWasRepacked} && {_selectedWeapon != ""}) then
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

    /*
        X5 Repack notification.
        Uses titleText + titleFadeOut so the message does not remain
        permanently on screen.
    */
    private _message = "";

    if (_interrupted) then
    {
        _message = "<t color='#FF3333' size='1.1' shadow='2' align='center'>REPACK INTERRUPTED</t>";
    }
    else
    {
        if (_completed > 0) then
        {
            _message = format
            [
                "<t color='#FF3333' size='1.1' shadow='2' align='center'>MAGAZINES REPACKED</t><br/><t color='#FFFFFF' size='0.9' shadow='2' align='center'>%1 magazine type(s) processed</t>",
                _completed
            ];
        }
        else
        {
            _message = "<t color='#FF3333' size='1.1' shadow='2' align='center'>NOTHING TO REPACK</t>";
        };
    };

    /*
        titleText supports Structured Text when the fourth parameter
        is true. Keep the message as a STRING so Arma can parse the
        <t> formatting itself.
    */
    titleText [_message, "PLAIN DOWN", -1, true, true];
    sleep 1.5;
    titleFadeOut 1;
};
