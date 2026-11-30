/*
    X5 Remove Stamina
    Author: X5XFiRE

    Opens the standalone X5 settings dialog.
*/

if (!hasInterface) exitWith {};
if (isNull player) exitWith {};
if (dialog) exitWith {};

createDialog "X5_SettingsDialog";

private _display = findDisplay 5870;
if (isNull _display) exitWith {};

(_display displayCtrl 1001) cbSetChecked (missionNamespace getVariable ["X5_RemoveStamina_RemoveStamina", true]);
(_display displayCtrl 1002) cbSetChecked (missionNamespace getVariable ["X5_RemoveStamina_RemoveFatigue", true]);
(_display displayCtrl 1003) cbSetChecked (missionNamespace getVariable ["X5_RemoveStamina_NoWeaponSway", true]);
(_display displayCtrl 1004) cbSetChecked (missionNamespace getVariable ["X5_RemoveStamina_AffectAI", true]);
(_display displayCtrl 1005) cbSetChecked (missionNamespace getVariable ["X5_RemoveStamina_ReapplyOnRespawn", true]);
