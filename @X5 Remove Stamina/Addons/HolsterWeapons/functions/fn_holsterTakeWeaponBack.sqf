/*
    X5 Holster Weapons

    Takes the stored rifle from the back and swaps it with the
    rifle currently in the player's hands.

    Example:
        Rifle A = stored on back
        Rifle B = currently equipped
        Take weapon back
            -> Rifle A becomes equipped
            -> Rifle B becomes the stored back weapon

    This prevents the currently equipped primary weapon from being
    silently deleted when the stored weapon is restored.
*/

params ["_unit"];

if (isNull _unit) exitWith {};
if (!local _unit) exitWith {};
if (vehicle _unit != _unit) exitWith {};

private _storedData = _unit getVariable ["X5_HolsterWeapons_Weapon", nil];
if (isNil "_storedData") exitWith {};

private _storedWeapon = _storedData select 0;
private _holder = _unit getVariable ["X5_HolsterWeapons_Holder", objNull];

/*
    Save the weapon currently in the player's hands before replacing it.
    This is the weapon that must remain on the back after the swap.
*/
private _currentData = [];
private _currentWeapon = primaryWeapon _unit;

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
    Stop the placement updater before changing the holder.
*/
private _eh = _unit getVariable ["X5_HolsterWeapons_EachFrameEH", -1];

if (_eh >= 0) then
{
    removeMissionEventHandler ["EachFrame", _eh];
};

/*
    Remove the currently equipped rifle first.
    It will be transferred into the existing back holder.
*/
if (_currentWeapon != "") then
{
    _unit removeWeapon _currentWeapon;
};

/*
    Restore the stored rifle into the player's primary weapon slot.
*/
_unit addWeapon _storedWeapon;
removeAllPrimaryWeaponItems _unit;

for "_i" from 1 to ((count _storedData) - 1) do
{
    _unit addWeaponItem [_storedWeapon, _storedData select _i];
};

/*
    If the player had another primary weapon, replace the visible weapon
    in the existing holder with that weapon.

    The holder remains attached to the player, so the original
    back-placement/orientation is preserved.
*/
if (
    !isNull _holder
    && {!(_currentData isEqualTo [])}
) then
{
    clearWeaponCargoGlobal _holder;
    _holder addWeaponWithAttachmentsCargoGlobal [_currentData, 1];

    /*
        Keep the holder associated with the new back weapon.
        The variable is updated so another Take/Put cycle remains valid.
    */
    _unit setVariable ["X5_HolsterWeapons_Weapon", _currentData];
}
else
{
    /*
        No weapon was in the player's hands, so the back holder
        can simply be removed.
    */
    if (!isNull _holder) then
    {
        detach _holder;
        deleteVehicle _holder;
    };

    _unit setVariable ["X5_HolsterWeapons_Holder", nil];
    _unit setVariable ["X5_HolsterWeapons_Weapon", nil];
};

/*
    Re-enable the original back-weapon orientation updater if
    the holder is still being used.
*/
if (!isNull (_unit getVariable ["X5_HolsterWeapons_Holder", objNull])) then
{
    private _newEH = addMissionEventHandler
    [
        "EachFrame",
        {
            private _unit = player;
            private _holder = _unit getVariable ["X5_HolsterWeapons_Holder", objNull];

            if (isNull _holder) exitWith
            {
                removeMissionEventHandler ["EachFrame", _thisEventHandler];
            };

            _holder setVectorDirAndUp
            [
                (
                    (_unit selectionPosition "rightShoulder")
                    vectorAdd [-0.10, -0.11, -0.05]
                )
                vectorFromTo
                (_unit selectionPosition "leftShoulder"),

                (_unit selectionPosition "spine3")
                vectorFromTo
                (_unit selectionPosition "launcher")
            ];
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
