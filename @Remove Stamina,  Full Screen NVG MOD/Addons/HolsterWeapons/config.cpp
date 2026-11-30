class CfgPatches
{
    class X5_HolsterWeapons
    {
        name = "X5 Holster Weapons";
        author = "X5XFiRE";
        requiredVersion = 1.00;
        requiredAddons[] = {"A3_Weapons_F"};
        units[] = {};
        weapons[] = {};
    };
};

class CfgFunctions
{
    class X5
    {
        class HolsterWeapons
        {
            file = "\HolsterWeapons\functions";

            class holsterInit
            {
                postInit = 1;
            };

            class holsterSetupActions {};
            class holsterPutWeaponOnBack {};
            class holsterTakeWeaponBack {};
            class holsterHideWeapon {};
            class holsterCleanup {};
        };
    };
};