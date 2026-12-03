/*
    X5 Magazine Repack
    ACE3-inspired ammo transfer simulation.

    Arguments:
      0: Magazine capacity NUMBER
      1: Current ammo counts ARRAY

    Return:
      Final ammo counts ARRAY
*/

params
[
    ["_capacity", 0, [0]],
    ["_ammoCounts", [], [[]]]
];

if (_capacity < 1 || {count _ammoCounts < 2}) exitWith {[]};

private _working = +_ammoCounts;
_working sort true;

private _low = 0;
private _high = (count _working) - 1;

while {_low < _high} do
{
    private _available = _working select _low;
    private _needed = _capacity - (_working select _high);

    if (_available <= 0) then
    {
        _low = _low + 1;
    }
    else
    {
        if (_needed <= 0) then
        {
            _high = _high - 1;
        }
        else
        {
            private _transfer = _available min _needed;
            _working set [_low, _available - _transfer];
            _working set [_high, (_working select _high) + _transfer];

            if ((_working select _low) isEqualTo 0) then
            {
                _low = _low + 1;
            };

            if ((_working select _high) isEqualTo _capacity) then
            {
                _high = _high - 1;
            };
        };
    };
};

_working select {_x > 0}
