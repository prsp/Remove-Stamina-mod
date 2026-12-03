/*
    X5 Magazine Repack
    Starts a repack session for each eligible magazine classname.
    The loaded weapon magazines are excluded. Only inventory magazines
    returned by magazinesAmmo are considered.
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

        // Snapshot only carried magazines, not loaded weapon magazines.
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

        private _events = [_capacity, _startCounts] call X5MagazineRepack_fnc_simulate;

        if (_events isEqualTo []) then {continue};

        // Verify exact ammo multiset still exists before any inventory mutation.
        private _current = (magazinesAmmo _unit) select
        {
            (_x select 0) isEqualTo _class
        };
        private _currentCounts = _current apply {_x select 1};

        private _checkCounts = +_startCounts;
        private _liveCounts = +_currentCounts;
        _checkCounts sort true;
        _liveCounts sort true;

        if !(_checkCounts isEqualTo _liveCounts) then
        {
            _interrupted = true;
        }
        else
        {
            // Derive the final magazine state from the simulated transfers.
            private _finalCounts = +_startCounts;
            {
                _finalCounts = +(_x select 1);
            } forEach _events;

            private _finalTotal = 0;
            {_finalTotal = _finalTotal + _x} forEach _finalCounts;

            // Do not commit if the simulation ever changes the total.
            if (_finalTotal != _expectedTotal) then
            {
                _interrupted = true;
            }
            else
            {
                // Replace only this classname in inventory. Do not touch loaded magazines.
                _unit removeMagazines _class;

                private _commitOK = true;
                {
                    if (_x > 0) then
                    {
                        _unit addMagazine [_class, _x];
                    };
                } forEach _finalCounts;

                // Verify resulting ammo total and magazine count.
                private _after = (magazinesAmmo _unit) select
                {
                    (_x select 0) isEqualTo _class
                };

                private _afterTotal = 0;
                {_afterTotal = _afterTotal + (_x select 1)} forEach _after;

                if (_afterTotal != _expectedTotal) then
                {
                    _commitOK = false;
                };

                if (_commitOK) then
                {
                    _completed = _completed + 1;
                }
                else
                {
                    _interrupted = true;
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
