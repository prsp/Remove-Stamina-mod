/*
    X5 Holster Weapons

    Stores up to two primary weapons on the player's back:
    - Slot 0 = left side
    - Slot 1 = right side

    The handgun remains available in the player's hands after a
    primary weapon is put away.

    Placement is based on the original AALSSW shoulder/spine
    vector calculation.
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
    Create a temporary VirtualMan_F exactly as the original script did.
    Arma's PutWeapon action fills Weapon_Empty with the real weapon model.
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
    Keep the original attachment method, but use separate lateral
    offsets for the left and right back slots.
*/
/*
    AALSSW-style weapon placement.

    The important part here is the weapon-holder orientation.
    Do NOT use the launcher selection / vectorFromTo calculation:
    that produces the extreme vertical/sideways placement seen in testing.

    Use the soldier shoulder proxy as the attachment point, then
    apply the same holder orientation pattern used by the original
    style of holster scripts.
*/
private _selection = ["leftshoulder", "rightshoulder"] select _slotIndex;

private _holder = "Weapon_Empty" createVehicle (getPosATL _unit);

_holder attachTo
[
    _unit,
    [0, -0.20, 0],
    _selection
];

_holder setDir 290;
_holder setVectorUp [0, -1, 0.9];

_holder setVariable ["X5_HolsterWeapons_Holder", true, true];

/*
    Keep the holder attached to the shoulder proxy.
    No EachFrame vector calculation is needed; attachTo follows
    the unit's animation automatically.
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
        }
    ];

    _unit setVariable ["X5_HolsterWeapons_EachFrameEH", _eh];
};

_man action ["PutWeapon", _holder, primaryWeapon _man];

private _timeout = diag_tickTime + 2;

waitUntil
{
    sleep 0.01;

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
    if (_eh >= 0 && {(count (_unit getVariable ["X5_HolsterWeapons_Slots", []])) == 0}) then
    {
        removeMissionEventHandler ["EachFrame", _eh];
        _unit setVariable ["X5_HolsterWeapons_EachFrameEH", nil];
    };

    deleteVehicle _holder;
};

private _newSlots = +_slots;
_newSlots pushBack [_primaryWeapon, _holder, _slotIndex];

_unit setVariable ["X5_HolsterWeapons_Slots", _newSlots];

/*
    The real primary weapon is removed only after the visible copy
    has successfully been created.
*/
_unit removeWeapon _baseWeapon;
