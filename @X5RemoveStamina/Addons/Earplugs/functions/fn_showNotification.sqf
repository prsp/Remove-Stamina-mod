/*
    X5 Earplugs
    Author: X5XFiRE

    Displays the X5 Earplugs HUD notification.
    The RscTitles resource handles the 2-second duration and fade-out.
*/

params [["_type", "FITTED"]];

if (!hasInterface) exitWith {};

private _resource = switch (toUpper _type) do
{
    case "REMOVED":
    {
        "X5_Earplugs_Removed"
    };

    case "FITTED":
    {
        "X5_Earplugs_Fitted"
    };

    default
    {
        "X5_Earplugs_Fitted"
    };
};

private _layer = "X5_Earplugs_HUD" call BIS_fnc_rscLayer;

_layer cutRsc [_resource, "PLAIN", 0.15, true];
