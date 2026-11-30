class CfgPatches
{
    class X5_Earplugs
    {
        name = "X5 Earplugs";
        author = "X5XFiRE";
        requiredVersion = 1.00;
        requiredAddons[] = {};
        units[] = {};
        weapons[] = {};
    };
};

class CfgFunctions
{
    class X5Earplugs
    {
        class Earplugs
        {
            file = "\Earplugs\functions";

            class init
            {
                postInit = 1;
            };
        };
    };
};
