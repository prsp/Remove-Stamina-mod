class CfgPatches
{
    class X5_RemoveStamina
    {
        name = "X5 Remove Stamina";
        author = "X5XFiRE";
        requiredVersion = 1.00;
        requiredAddons[] =
        {
            "A3_Weapons_F"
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
            file = "\DisableStamina\functions";

            class settings
            {
                preInit = 1;
            };

            class init
            {
                postInit = 1;
            };

            class refresh
            {
            };

            class disableUnit
            {
            };
        };
    };
};

class cfgWeapons
{
    class Binocular;

    class NVGoggles : Binocular
    {
        modelOptics = "";
    };

    class NVGoggles_INDEP : NVGoggles
    {
        modelOptics = "";
    };

    class NVGoggles_OPFOR : NVGoggles
    {
        modelOptics = "";
    };

    class Integrated_NVG_F : NVGoggles
    {
        modelOptics = "";
    };

    class Integrated_NVG_TI_0_F : NVGoggles
    {
        modelOptics = "";
    };

    class Integrated_NVG_TI_1_F : NVGoggles
    {
        modelOptics = "";
    };

    class O_NVGoggles_hex_F : NVGoggles
    {
        modelOptics = "";
    };

    class O_NVGoggles_urb_F : NVGoggles
    {
        modelOptics = "";
    };

    class O_NVGoggles_ghex_F : NVGoggles
    {
        modelOptics = "";
    };

    class NVGoggles_tna_F : NVGoggles
    {
        modelOptics = "";
    };

    class NVGogglesB_blk_F : NVGoggles
    {
        modelOptics = "";
    };

    class NVGogglesB_grn_F : NVGoggles
    {
        modelOptics = "";
    };

    class NVGogglesB_gry_F : NVGoggles
    {
        modelOptics = "";
    };
};
