class CfgPatches
{
    class X5_RemoveStamina
    {
        name = "X5 Remove Stamina";
        author = "X5XFiRE";
        requiredVersion = 1.00;
        requiredAddons[] =
        {
            "A3_Weapons_F",
            "A3_UI_F"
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

            class openSettings
            {
            };

            class saveSettings
            {
            };
        };
    };
};

class RscText;
class RscButton;
class RscCheckbox;
class RscFrame;

class X5_SettingsDialog
{
    idd = 5870;
    movingEnable = 0;
    enableSimulation = 1;

    class controlsBackground
    {
        class Background : RscText
        {
            idc = -1;
            x = 0.34;
            y = 0.25;
            w = 0.32;
            h = 0.50;
            colorBackground[] = {0,0,0,0.85};
        };

        class Header : RscText
        {
            idc = -1;
            x = 0.34;
            y = 0.25;
            w = 0.32;
            h = 0.055;
            text = "X5 REMOVE STAMINA";
            colorBackground[] = {0.15,0.15,0.15,1};
            colorText[] = {1,1,1,1};
            sizeEx = 0.028;
        };

        class Footer : RscText
        {
            idc = -1;
            x = 0.34;
            y = 0.70;
            w = 0.32;
            h = 0.05;
            text = "Settings are saved to your Arma 3 profile.";
            colorText[] = {0.7,0.7,0.7,1};
            sizeEx = 0.018;
        };
    };

    class controls
    {
        class RemoveStaminaLabel : RscText
        {
            idc = -1;
            x = 0.37;
            y = 0.325;
            w = 0.22;
            h = 0.035;
            text = "Remove Stamina";
            colorText[] = {1,1,1,1};
            sizeEx = 0.022;
        };

        class RemoveStamina : RscCheckbox
        {
            idc = 1001;
            x = 0.60;
            y = 0.325;
            w = 0.035;
            h = 0.035;
        };

        class RemoveFatigueLabel : RscText
        {
            idc = -1;
            x = 0.37;
            y = 0.385;
            w = 0.22;
            h = 0.035;
            text = "Remove Fatigue";
            colorText[] = {1,1,1,1};
            sizeEx = 0.022;
        };

        class RemoveFatigue : RscCheckbox
        {
            idc = 1002;
            x = 0.60;
            y = 0.385;
            w = 0.035;
            h = 0.035;
        };

        class NoWeaponSwayLabel : RscText
        {
            idc = -1;
            x = 0.37;
            y = 0.445;
            w = 0.22;
            h = 0.035;
            text = "No Weapon Sway";
            colorText[] = {1,1,1,1};
            sizeEx = 0.022;
        };

        class NoWeaponSway : RscCheckbox
        {
            idc = 1003;
            x = 0.60;
            y = 0.445;
            w = 0.035;
            h = 0.035;
        };

        class AffectAI_Label : RscText
        {
            idc = -1;
            x = 0.37;
            y = 0.505;
            w = 0.22;
            h = 0.035;
            text = "Affect AI Teammates";
            colorText[] = {1,1,1,1};
            sizeEx = 0.022;
        };

        class AffectAI : RscCheckbox
        {
            idc = 1004;
            x = 0.60;
            y = 0.505;
            w = 0.035;
            h = 0.035;
        };

        class ReapplyRespawnLabel : RscText
        {
            idc = -1;
            x = 0.37;
            y = 0.565;
            w = 0.22;
            h = 0.035;
            text = "Reapply on Respawn";
            colorText[] = {1,1,1,1};
            sizeEx = 0.022;
        };

        class ReapplyRespawn : RscCheckbox
        {
            idc = 1005;
            x = 0.60;
            y = 0.565;
            w = 0.035;
            h = 0.035;
        };

        class Save : RscButton
        {
            idc = 2001;
            x = 0.37;
            y = 0.635;
            w = 0.12;
            h = 0.045;
            text = "SAVE";
            action = "call X5_fnc_saveSettings;";
        };

        class Cancel : RscButton
        {
            idc = 2002;
            x = 0.51;
            y = 0.635;
            w = 0.12;
            h = 0.045;
            text = "CANCEL";
            action = "closeDialog 0;";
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
