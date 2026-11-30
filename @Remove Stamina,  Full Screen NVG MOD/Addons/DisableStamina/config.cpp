class CfgPatches
{
    class X5_RemoveStamina
    {
        name = "X5 Remove Stamina";
        author = "X5XFiRE";
        requiredVersion = 1.00;
        requiredAddons[] =
        {
            "A3_Characters_F_BLUFOR"
        };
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
            file = "\X5_RemoveStamina\functions";

            class init
            {
                postInit = 1;
            };
        };
    };
};
