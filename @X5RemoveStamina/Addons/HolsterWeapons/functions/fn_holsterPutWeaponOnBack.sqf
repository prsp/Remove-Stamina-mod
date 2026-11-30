/*
    X5 Holster Weapons
    Author: X5XFiRE

    Stores up to two primary weapons on the player's back.

    Positioning is based directly on the original AALSSW.sqf:
    - Weapon_Empty attached to the player's "launcher" selection.
    - EachFrame orientation uses rightShoulder, leftshoulder,
      spine3 and launcher selection positions.

    Slot 0 uses the original AALSSW positioning.
    Slot 1 mirrors the same shoulder orientation for a second rifle.
*/

params ["_unit"];

if (isNull _unit) exitWith {};
if (!local _unit) exitWith {};
if (vehicle _unit != _unit) exitWith {};
if (primaryWeapon _unit == "") exitWith {};

private _slots = _unit getVariable ["X5_HolsterWeapons_Slots", []];

if ((count _slots) >= 2) exitWith {};

private _primaryWeapon = [];
private _currentPrimary = primaryWeapon _unit;

{
    if ((_x select 0) == _currentPrimary) exitWith
    {
        _primaryWeapon = +_x;
    };
} forEach (weaponsItems _unit);

if (_primaryWeapon isEqualTo []) exitWith {};

private _baseWeapon = _primaryWeapon select 0;
private _slotIndex = count _slots;

/*
    Create the temporary weapon carrier exactly like AALSSW.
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

for "_i" from 1 to ((count _primaryWeapon) - 1) do
{
    _man addWeaponItem [_baseWeapon, _primaryWeapon select _i];
};

/*
    ORIGINAL AALSSW POSITION:
        attachTo [player,[0.05,-0.03,-0.03],"launcher"];

    For the second slot we use the same attachment point with a
    small mirrored lateral offset. The orientation itself is also
    mirrored so the two rifles can occupy opposite sides.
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
    This is the original AALSSW orientation calculation.

    Slot 0 = exact original orientation.
    Slot 1 = mirrored shoulder direction for the second rifle.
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

    _unit setVariable ["X5_HolsterWeapons_EachFrameEH", _eh];
};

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

if (isNull _holder || {count (weaponCargo _holder) == 0}) exitWith
{
    removeMissionEventHandler ["EachFrame", _eh];
    deleteVehicle _holder;
};

private _newSlots = +_slots;
_newSlots pushBack [_primaryWeapon, _holder, _slotIndex, _eh];

_unit setVariable ["X5_HolsterWeapons_Slots", _newSlots];

/*
    Remove the real primary only after the visible weapon holder
    has successfully received the weapon.
*/
_unit removeWeapon _baseWeapon;
