/*
    X5 Holster Weapons
    Author: X5XFiRE

    Retrieves the left-back rifle first.

    If two rifles are stored:
        Slot 0 = Rifle A / left back
        Slot 1 = Rifle B / right back

    If the player is holding a handgun, Take weapon back simply
    equips Rifle A and leaves Rifle B on the right back.

    If another primary rifle is currently equipped, that rifle is
    transferred into the slot that was just freed, producing a
    clean weapon swap.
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

if (isNull _holder) exitWith {};

private _storedWeapon = _storedData select 0;
private _currentPrimary = primaryWeapon _unit;
private _currentData = [];

/*
    Important:
    currentWeapon may be a handgun while the player has no primary
    rifle in hand. We only swap a rifle if primaryWeapon exists.
*/
if (_currentPrimary != "") then
{
    {
        if ((_x select 0) == _currentPrimary) exitWith
        {
            _currentData = +_x;
        };
    } forEach (weaponsItems _unit);
};

private _eh = _unit getVariable ["X5_HolsterWeapons_EachFrameEH", -1];

if (_eh >= 0) then
{
    removeMissionEventHandler ["EachFrame", _eh];
    _unit setVariable ["X5_HolsterWeapons_EachFrameEH", -1];
};

/*
    If a primary rifle is equipped, put it into the holder being freed.
    Otherwise simply retrieve the stored rifle.
*/
if (_currentPrimary != "") then
{
    _unit removeWeapon _currentPrimary;

    clearWeaponCargoGlobal _holder;
    clearMagazineCargoGlobal _holder;
    clearItemCargoGlobal _holder;
    clearBackpackCargoGlobal _holder;

    _holder addWeaponWithAttachmentsCargoGlobal [_currentData, 1];
};

_unit addWeapon _storedWeapon;
removeAllPrimaryWeaponItems _unit;

for "_i" from 1 to ((count _storedData) - 1) do
{
    _unit addWeaponItem [_storedWeapon, _storedData select _i];
};

/*
    The first slot is now occupied by the rifle that was previously
    in the player's hands, or removed entirely if the player had
    only a handgun equipped.
*/
if (_currentPrimary != "") then
{
    _slots set [0, [_currentData, _holder, 0]];
}
else
{
    detach _holder;
    deleteVehicle _holder;
    _slots deleteAt 0;
};

_unit setVariable ["X5_HolsterWeapons_Slots", _slots];

/*
    Re-create the same AALSSW EachFrame orientation for every
    remaining holder.
*/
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
                _unit setVariable ["X5_HolsterWeapons_EachFrameEH", -1];
            };

            private _rightShoulder = _unit selectionPosition "rightShoulder";
            private _leftShoulder = _unit selectionPosition "leftshoulder";
            private _spine3 = _unit selectionPosition "spine3";
            private _launcher = _unit selectionPosition "launcher";

            {
                private _holder = _x select 1;
                private _slotIndex = _x select 2;

                if (!isNull _holder) then
                {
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
    _unit setVariable ["X5_HolsterWeapons_EachFrameEH", -1];
};

if (primaryWeapon _unit != "") then
{
    _unit selectWeapon (primaryWeapon _unit);
};
