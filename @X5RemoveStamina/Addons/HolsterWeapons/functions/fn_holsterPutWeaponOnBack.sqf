/*
    X5 Holster Weapons
    Author: X5XFiRE

    Stores up to two primary weapons on the player's back.

    AALSSW reference:
    - Weapon_Empty holder
    - attachTo [player,[0.05,-0.03,-0.03],"launcher"]
    - EachFrame orientation using rightShoulder, leftshoulder,
      spine3 and launcher.
    
    Slot 0 = AALSSW original left-back position.
    Slot 1 = same AALSSW method mirrored to the opposite shoulder.
*/

params ["_unit"];

if (isNull _unit) exitWith {};
if (!local _unit) exitWith {};
if (vehicle _unit != _unit) exitWith {};
if (primaryWeapon _unit == "") exitWith {};

private _slots = _unit getVariable ["X5_HolsterWeapons_Slots", []];

if ((count _slots) >= 2) exitWith {};

private _primaryData = [];
private _currentPrimary = primaryWeapon _unit;

{
    if ((_x select 0) == _currentPrimary) exitWith
    {
        _primaryData = +_x;
    };
} forEach (weaponsItems _unit);

if (_primaryData isEqualTo []) exitWith {};

private _baseWeapon = _primaryData select 0;
private _slotIndex = count _slots;

/*
    AALSSW creates a VirtualMan and uses PutWeapon to transfer the
    weapon into a Weapon_Empty holder. Keep that mechanism intact.
*/
private _man = createAgent
[
    "VirtualMan_F",
    (_unit modelToWorld [0, -2, 0]),
    [],
    0,
    "NONE"
];

_man attachTo [_unit, [0, 0, 10], "pelvis"];
_man setAnimSpeedCoef 100;
_man allowDamage false;

_man addWeapon _baseWeapon;
removeAllPrimaryWeaponItems _man;

for "_i" from 1 to ((count _primaryData) - 1) do
{
    _man addWeaponItem [_baseWeapon, _primaryData select _i];
};

/*
    ORIGINAL AALSSW:
        [0.05,-0.03,-0.03]

    Slot 1 uses the same attachment method with the lateral
    coordinate mirrored for the second rifle.
*/
private _attachOffset =
    if (_slotIndex == 0) then
    {
        [0.05, -0.03, -0.03]
    }
    else
    {
        [-0.05, -0.03, -0.03]
    };

private _holder = "Weapon_Empty" createVehicle (getPosATL _unit);

_holder attachTo
[
    _unit,
    _attachOffset,
    "launcher"
];

_holder setVariable ["X5_HolsterWeapons_Holder", true, true];

/*
    Exact AALSSW orientation for slot 0.
    Slot 1 mirrors the shoulder direction so the second rifle
    occupies the opposite side.
*/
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

/*
    One shared EachFrame handler keeps both holders aligned to
    the player's skeleton, exactly like the original script.
*/
private _eh = _unit getVariable ["X5_HolsterWeapons_EachFrameEH", -1];

if (_eh < 0) then
{
    _eh = addMissionEventHandler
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

    _unit setVariable ["X5_HolsterWeapons_EachFrameEH", _eh];
};

/*
    Original AALSSW transfer.
*/
_man action ["PutWeapon", _holder, primaryWeapon _man];

private _timeout = diag_tickTime + 2;

waitUntil
{
    sleep 0.001;

    (
        !isNull _holder
        && {count (weaponCargo _holder) > 0}
        && {((weaponCargo _holder) select 0) == _baseWeapon}
    )
    || {diag_tickTime > _timeout}
};

detach _man;
deleteVehicle _man;

if (
    isNull _holder
    || {count (weaponCargo _holder) == 0}
    || {((weaponCargo _holder) select 0) != _baseWeapon}
) exitWith
{
    if (_eh >= 0 && {(count _slots) == 0}) then
    {
        removeMissionEventHandler ["EachFrame", _eh];
        _unit setVariable ["X5_HolsterWeapons_EachFrameEH", -1];
    };

    deleteVehicle _holder;
};

/*
    Only remove the real weapon after the holder contains it.
*/
_unit removeWeapon _baseWeapon;

private _newSlots = +_slots;
_newSlots pushBack [_primaryData, _holder, _slotIndex];

_unit setVariable ["X5_HolsterWeapons_Slots", _newSlots];
