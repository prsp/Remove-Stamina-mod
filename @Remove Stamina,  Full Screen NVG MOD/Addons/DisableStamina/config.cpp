class CfgPatches
{
    class X5_RemoveStamina
    {
        name = "X5 Remove Stamina";
        author = "X5XFiRE";
        requiredVersion = 1.00;
        requiredAddons[] = {};
        units[] = {};
        weapons[] = {};
    };
};

class CfgFunctions
{
    class X5
    {
        class RemoveStamina
        {
            file = "\DisableStamina\functions";

            class init
            {
                postInit = 1;
            };

            class disableUnit
            {
            };
        };
    };
};
