class CfgPatches
{
    class X5_MagazineRepack
    {
        name = "X5 Magazine Repack";
        author = "X5XFiRE";
        requiredVersion = 1.00;
        requiredAddons[] = {"A3_Weapons_F"};
        units[] = {};
        weapons[] = {};
    };
};

class CfgFunctions
{
    class X5MagazineRepack
    {
        tag = "X5MagazineRepack";

        class MagazineRepack
        {
            file = "\MagazineRepack\functions";

            class init
            {
                postInit = 1;
            };

            class canRepack {};
            class simulate {};
            class start {};
        };
    };
};
