/*
    X5 Holster Weapons

    Retrieves the leftmost stored primary weapon first.

    If two rifles are stored:
        Left back  = Rifle A
        Right back = Rifle B

    Take weapon back:
        Hand = Rifle A
        Right back = Rifle B

    The handgun and its inventory state are not touched.
*/

params ["_unit"];

if (isNull _unit) exitWith {};
if (!local _unit) exitWith {};
if (vehicle _unit != _unit) exitWith {};

private _slots = _unit getVariable ["X5_HolsterWeapons_Slots", []];
if ((count _slots) == 0) exitWith {};

private _slot = _slots select 0;
private _storedData = _slot select 0;
private _holder = _slot select 1;
private _storedWeapon = _storedData select 0;

if (isNull _holder) exitWith {};

private _currentWeapon = primaryWeapon _unit;
private _currentData = [];

if (_currentWeapon != "") then
{
    {
        if ((_x select 0) == _currentWeapon) exitWith
        {
            _currentData = +_x;
        };
    } forEach (weaponsItems _unit);
};

/*
    If another primary weapon is currently equipped, do not destroy it.
    Move it into the left back slot that is being freed.
*/
private _eh = _unit getVariable ["X5_HolsterWeapons_EachFrameEH", -1];

if (_eh >= 0) then
{
    removeMissionEventHandler ["EachFrame", _eh];
};

if (_currentWeapon != "") then
{
    _unit removeWeapon _currentWeapon;
};

_unit addWeapon _storedWeapon;
removeAllPrimaryWeaponItems _unit;

for "_i" from 1 to ((count _storedData) - 1) do
{
    _unit addWeaponItem [_storedWeapon, _storedData select _i];
};

if (!(_currentData isEqualTo [])) then
{
    clearWeaponCargoGlobal _holder;
    _holder addWeaponWithAttachmentsCargoGlobal [_currentData, 1];

    _slots set [0, [_currentData, _holder, 0]];
}
else
{
    detach _holder;
    deleteVehicle _holder;
    _slots deleteAt 0;
};

/*
    If a right-side weapon remains, move its holder into the left
    position so the next weapon is always the first one retrieved.
*/
if ((count _slots) > 0) then
{
    private _remaining = _slots select 0;
    private _remainingHolder = _remaining select 1;

    if (!isNull _remainingHolder) then
    {
        _remainingHolder attachTo
        [
            _unit,
            [-0.16, -0.03, -0.03],
            "launcher"
        ];

        _remaining set [2, 0];
        _slots set [0, _remaining];
    };
};

_unit setVariable ["X5_HolsterWeapons_Slots", _slots];

if ((count _slots) > 0) then
{
    private _newEH = addMissionEventHandler
    [
        "EachFrame",
        {
            private _unit = player;
            private _slots = _unit getVariable ["X5_HolsterWeapons_Slots", []];

            if ((count _slots) == 0) exitWith
            {
                removeMissionEventHandler ["EachFrame", _thisEventHandler];
                _unit setVariable ["X5_HolsterWeapons_EachFrameEH", nil];
            };

            {
                private _holder = _x select 1;
                private _slotIndex = _x select 2;

                if (!isNull _holder) then
                {
                    private _rightShoulder = _unit selectionPosition "rightShoulder";
                    private _leftShoulder = _unit selectionPosition "leftshoulder";
                    private _spine3 = _unit selectionPosition "spine3";
                    private _launcher = _unit selectionPosition "launcher";

                    if (_slotIndex == 0) then
                    {
                        _holder setVectorDirAndUp
                        [
                            ((_rightShoulder vectorAdd [-0.10, -0.11, -0.05])
                                vectorFromTo
                            _leftShoulder),
                            _spine3 vectorFromTo _launcher
                        ];
                    }
                    else
                    {
                        _holder setVectorDirAndUp
                        [
                            ((_leftShoulder vectorAdd [0.10, -0.11, -0.05])
                                vectorFromTo
                            _rightShoulder),
                            _spine3 vectorFromTo _launcher
                        ];
                    };
                };
            } forEach _slots;
        }
    ];

    _unit setVariable ["X5_HolsterWeapons_EachFrameEH", _newEH];
}
else
{
    _unit setVariable ["X5_HolsterWeapons_EachFrameEH", nil];
};

if (primaryWeapon _unit != "") then
{
    _unit selectWeapon (primaryWeapon _unit);
};
