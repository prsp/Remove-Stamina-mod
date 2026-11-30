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

class X5_SettingsDialog
{
    idd = 5870;
    movingEnable = 0;
    enableSimulation = 1;

    class controlsBackground
    {
        class Shadow : RscText
        {
            idc = -1;
            x = 0.325;
            y = 0.235;
            w = 0.36;
            h = 0.535;
            colorBackground[] = {0,0,0,0.45};
        };

        class Background : RscText
        {
            idc = -1;
            x = 0.335;
            y = 0.245;
            w = 0.35;
            h = 0.515;
            colorBackground[] = {0.015,0.015,0.015,0.96};
        };

        class Header : RscText
        {
            idc = -1;
            x = 0.335;
            y = 0.245;
            w = 0.35;
            h = 0.065;
            text = "X5 REMOVE STAMINA";
            colorBackground[] = {0.55,0.34,0.05,1};
            colorText[] = {1,1,1,1};
            sizeEx = 0.030;
            font = "PuristaMedium";
        };

        class HeaderRight : RscText
        {
            idc = -1;
            x = 0.605;
            y = 0.245;
            w = 0.065;
            h = 0.065;
            text = "X5";
            colorText[] = {1,0.88,0.45,1};
            sizeEx = 0.025;
            font = "PuristaMedium";
            align = "right";
        };

        class Subtitle : RscText
        {
            idc = -1;
            x = 0.365;
            y = 0.325;
            w = 0.29;
            h = 0.035;
            text = "GAMEPLAY SETTINGS";
            colorText[] = {1,0.72,0.25,1};
            sizeEx = 0.019;
            font = "PuristaMedium";
        };

        class Row1 : RscText
        {
            idc = -1;
            x = 0.36;
            y = 0.365;
            w = 0.30;
            h = 0.055;
            colorBackground[] = {0.08,0.08,0.08,1};
        };

        class Row2 : RscText
        {
            idc = -1;
            x = 0.36;
            y = 0.425;
            w = 0.30;
            h = 0.055;
            colorBackground[] = {0.055,0.055,0.055,1};
        };

        class Row3 : RscText
        {
            idc = -1;
            x = 0.36;
            y = 0.485;
            w = 0.30;
            h = 0.055;
            colorBackground[] = {0.08,0.08,0.08,1};
        };

        class Row4 : RscText
        {
            idc = -1;
            x = 0.36;
            y = 0.545;
            w = 0.30;
            h = 0.055;
            colorBackground[] = {0.055,0.055,0.055,1};
        };

        class Row5 : RscText
        {
            idc = -1;
            x = 0.36;
            y = 0.605;
            w = 0.30;
            h = 0.055;
            colorBackground[] = {0.08,0.08,0.08,1};
        };

        class Footer : RscText
        {
            idc = -1;
            x = 0.36;
            y = 0.705;
            w = 0.30;
            h = 0.025;
            text = "Settings are saved to your Arma 3 profile.";
            colorText[] = {0.55,0.55,0.55,1};
            sizeEx = 0.015;
            align = "center";
        };
    };

    class controls
    {
        class RemoveStaminaLabel : RscText
        {
            idc = -1;
            x = 0.375;
            y = 0.375;
            w = 0.21;
            h = 0.028;
            text = "REMOVE STAMINA";
            colorText[] = {1,1,1,1};
            sizeEx = 0.019;
            font = "PuristaMedium";
        };

        class RemoveStaminaDesc : RscText
        {
            idc = -1;
            x = 0.375;
            y = 0.400;
            w = 0.21;
            h = 0.020;
            text = "Disable stamina drain";
            colorText[] = {0.60,0.60,0.60,1};
            sizeEx = 0.014;
        };

        class RemoveStamina : RscCheckbox
        {
            idc = 1001;
            x = 0.615;
            y = 0.375;
            w = 0.030;
            h = 0.030;
        };

        class RemoveFatigueLabel : RscText
        {
            idc = -1;
            x = 0.375;
            y = 0.435;
            w = 0.21;
            h = 0.028;
            text = "REMOVE FATIGUE";
            colorText[] = {1,1,1,1};
            sizeEx = 0.019;
            font = "PuristaMedium";
        };

        class RemoveFatigueDesc : RscText
        {
            idc = -1;
            x = 0.375;
            y = 0.460;
            w = 0.21;
            h = 0.020;
            text = "Disable fatigue effects";
            colorText[] = {0.60,0.60,0.60,1};
            sizeEx = 0.014;
        };

        class RemoveFatigue : RscCheckbox
        {
            idc = 1002;
            x = 0.615;
            y = 0.435;
            w = 0.030;
            h = 0.030;
        };

        class NoWeaponSwayLabel : RscText
        {
            idc = -1;
            x = 0.375;
            y = 0.495;
            w = 0.21;
            h = 0.028;
            text = "NO WEAPON SWAY";
            colorText[] = {1,1,1,1};
            sizeEx = 0.019;
            font = "PuristaMedium";
        };

        class NoWeaponSwayDesc : RscText
        {
            idc = -1;
            x = 0.375;
            y = 0.520;
            w = 0.21;
            h = 0.020;
            text = "Maximum aim stability";
            colorText[] = {0.60,0.60,0.60,1};
            sizeEx = 0.014;
        };

        class NoWeaponSway : RscCheckbox
        {
            idc = 1003;
            x = 0.615;
            y = 0.495;
            w = 0.030;
            h = 0.030;
        };

        class AffectAI_Label : RscText
        {
            idc = -1;
            x = 0.375;
            y = 0.555;
            w = 0.21;
            h = 0.028;
            text = "AFFECT AI TEAMMATES";
            colorText[] = {1,1,1,1};
            sizeEx = 0.019;
            font = "PuristaMedium";
        };

        class AffectAIDesc : RscText
        {
            idc = -1;
            x = 0.375;
            y = 0.580;
            w = 0.21;
            h = 0.020;
            text = "Apply settings to group AI";
            colorText[] = {0.60,0.60,0.60,1};
            sizeEx = 0.014;
        };

        class AffectAI : RscCheckbox
        {
            idc = 1004;
            x = 0.615;
            y = 0.555;
            w = 0.030;
            h = 0.030;
        };

        class ReapplyRespawnLabel : RscText
        {
            idc = -1;
            x = 0.375;
            y = 0.615;
            w = 0.21;
            h = 0.028;
            text = "REAPPLY ON RESPAWN";
            colorText[] = {1,1,1,1};
            sizeEx = 0.019;
            font = "PuristaMedium";
        };

        class ReapplyRespawnDesc : RscText
        {
            idc = -1;
            x = 0.375;
            y = 0.640;
            w = 0.21;
            h = 0.020;
            text = "Restore settings after death";
            colorText[] = {0.60,0.60,0.60,1};
            sizeEx = 0.014;
        };

        class ReapplyRespawn : RscCheckbox
        {
            idc = 1005;
            x = 0.615;
            y = 0.615;
            w = 0.030;
            h = 0.030;
        };

        class Save : RscButton
        {
            idc = 2001;
            x = 0.375;
            y = 0.670;
            w = 0.135;
            h = 0.040;
            text = "SAVE SETTINGS";
            colorText[] = {1,1,1,1};
            colorBackground[] = {0.55,0.34,0.05,1};
            colorBackgroundActive[] = {0.72,0.48,0.08,1};
            colorFocused[] = {1,0.88,0.45,1};
            sizeEx = 0.018;
            font = "PuristaMedium";
            action = "call X5_fnc_saveSettings;";
        };

        class Cancel : RscButton
        {
            idc = 2002;
            x = 0.520;
            y = 0.670;
            w = 0.135;
            h = 0.040;
            text = "CANCEL";
            colorText[] = {0.85,0.85,0.85,1};
            colorBackground[] = {0.12,0.12,0.12,1};
            colorBackgroundActive[] = {0.22,0.22,0.22,1};
            sizeEx = 0.018;
            font = "PuristaMedium";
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
