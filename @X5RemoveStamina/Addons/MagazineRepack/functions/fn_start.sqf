/*
    X5 Magazine Repack
    Starts a repack session per eligible magazine classname.

    The implementation follows ACE3's safe workflow:
    snapshot -> simulate -> validate -> commit -> verify.

    Only inventory magazines are changed. Loaded weapon magazines
    are excluded and remain untouched.
*/

if (!hasInterface || {isNull player} || {!alive player}) exitWith {};
if (player getVariable ["X5_MagazineRepack_Busy", false]) exitWith {};

private _unit = player;
private _eligibleClasses = [_unit] call X5MagazineRepack_fnc_canRepack;

if (_eligibleClasses isEqualTo []) exitWith
{
    hintSilent parseText "<t color='#FF3333' size='1.1' shadow='2' align='center'>NOTHING TO REPACK</t>";
};

_unit setVariable ["X5_MagazineRepack_Busy", true];

[
    _unit,
    _eligibleClasses
] spawn
{
    params ["_unit", "_classes"];

    private _completed = 0;
    private _interrupted = false;

    {
        if (!alive _unit || {!local _unit}) exitWith {_interrupted = true};

        private _class = _x;
        private _capacity = getNumber (configFile >> "CfgMagazines" >> _class >> "count");

        // Snapshot the inventory magazines of this exact classname.
        private _snapshot = (magazinesAmmo _unit) select
        {
            (_x select 0) isEqualTo _class
            && {(_x select 1) > 0}
            && {(_x select 1) < _capacity}
        };

        if (count _snapshot < 2) then {continue};

        private _startCounts = _snapshot apply {_x select 1};
        private _expectedTotal = 0;
        {_expectedTotal = _expectedTotal + _x} forEach _startCounts;

        // ACE3-style simulation transfers ammo from low-count mags to high-count mags.
        private _finalCounts = [_capacity, _startCounts] call X5MagazineRepack_fnc_simulate;

        if (_finalCounts isEqualTo []) then {continue};

        private _simulatedTotal = 0;
        {_simulatedTotal = _simulatedTotal + _x} forEach _finalCounts;

        if (_simulatedTotal != _expectedTotal) then
        {
            _interrupted = true;
        }
        else
        {
            // Verify that the inventory has not changed since snapshot.
            private _liveSnapshot = (magazinesAmmo _unit) select
            {
                (_x select 0) isEqualTo _class
                && {(_x select 1) > 0}
                && {(_x select 1) < _capacity}
            };

            private _liveCounts = _liveSnapshot apply {_x select 1};
            private _beforeSorted = +_startCounts;
            private _liveSorted = +_liveCounts;
            _beforeSorted sort true;
            _liveSorted sort true;

            if !(_beforeSorted isEqualTo _liveSorted) then
            {
                _interrupted = true;
            }
            else
            {
                /*
                    Commit:
                    remove only the inventory magazines of this classname,
                    then recreate the simulated result explicitly.

                    Weapon-loaded magazines are not included by magazinesAmmo
                    and are therefore not touched by removeMagazines.
                */
                _unit removeMagazines _class;

                {
                    _unit addMagazine [_class, _x];
                } forEach _finalCounts;

                // Verify total ammo after commit.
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

        if (_interrupted) exitWith {};
        uiSleep 0.05;
    } forEach _classes;

    _unit setVariable ["X5_MagazineRepack_Busy", false];

    if (_interrupted) then
    {
        hintSilent parseText "<t color='#FF3333' size='1.1' shadow='2' align='center'>REPACK INTERRUPTED</t>";
    }
    else
    {
        if (_completed > 0) then
        {
            hintSilent parseText format
            [
                "<t color='#FF3333' size='1.1' shadow='2' align='center'>MAGAZINES REPACKED</t><br/><t color='#FFFFFF' size='0.9' shadow='2' align='center'>%1 magazine type(s) processed</t>",
                _completed
            ];
        }
        else
        {
            hintSilent parseText "<t color='#FF3333' size='1.1' shadow='2' align='center'>NOTHING TO REPACK</t>";
        };
    };
};
