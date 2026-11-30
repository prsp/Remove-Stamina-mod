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
            x = 0.245;
            y = 0.190;
            w = 0.51;
            h = 0.625;
            colorBackground[] = {0,0,0,0.45};
        };

        class Background : RscText
        {
            idc = -1;
            x = 0.255;
            y = 0.200;
            w = 0.49;
            h = 0.605;
            colorBackground[] = {0.015,0.015,0.015,0.96};
        };

        class Header : RscText
        {
            idc = -1;
            x = 0.255;
            y = 0.200;
            w = 0.49;
            h = 0.075;
            text = "X5 REMOVE STAMINA";
            colorBackground[] = {0.55,0.34,0.05,1};
            colorText[] = {1,1,1,1};
            sizeEx = 0.040;
            font = "PuristaMedium";
        };

        class HeaderRight : RscText
        {
            idc = -1;
            x = 0.645;
            y = 0.200;
            w = 0.075;
            h = 0.075;
            text = "X5";
            colorText[] = {1,0.88,0.45,1};
            sizeEx = 0.034;
            font = "PuristaMedium";
            align = "right";
        };

        class Subtitle : RscText
        {
            idc = -1;
            x = 0.285;
            y = 0.295;
            w = 0.43;
            h = 0.050;
            text = "GAMEPLAY SETTINGS";
            colorText[] = {1,0.72,0.25,1};
            sizeEx = 0.028;
            font = "PuristaMedium";
        };

        class Row1 : RscText
        {
            idc = -1;
            x = 0.275;
            y = 0.345;
            w = 0.45;
            h = 0.075;
            colorBackground[] = {0.08,0.08,0.08,1};
        };

        class Row2 : RscText
        {
            idc = -1;
            x = 0.275;
            y = 0.425;
            w = 0.45;
            h = 0.075;
            colorBackground[] = {0.055,0.055,0.055,1};
        };

        class Row3 : RscText
        {
            idc = -1;
            x = 0.275;
            y = 0.505;
            w = 0.45;
            h = 0.075;
            colorBackground[] = {0.08,0.08,0.08,1};
        };

        class Row4 : RscText
        {
            idc = -1;
            x = 0.275;
            y = 0.585;
            w = 0.45;
            h = 0.075;
            colorBackground[] = {0.055,0.055,0.055,1};
        };

        class Row5 : RscText
        {
            idc = -1;
            x = 0.275;
            y = 0.665;
            w = 0.45;
            h = 0.075;
            colorBackground[] = {0.08,0.08,0.08,1};
        };

        class Footer : RscText
        {
            idc = -1;
            x = 0.275;
            y = 0.790;
            w = 0.30;
            h = 0.050;
            text = "Settings are saved to your Arma 3 profile.";
            colorText[] = {0.55,0.55,0.55,1};
            sizeEx = 0.020;
            align = "center";
        };
    };

    class controls
    {
        class RemoveStaminaLabel : RscText
        {
            idc = -1;
            x = 0.295;
            y = 0.355;
            w = 0.32;
            h = 0.040;
            text = "REMOVE STAMINA";
            colorText[] = {1,1,1,1};
            sizeEx = 0.028;
            font = "PuristaMedium";
        };

        class RemoveStaminaDesc : RscText
        {
            idc = -1;
            x = 0.295;
            y = 0.390;
            w = 0.32;
            h = 0.029;
            text = "Disable stamina drain";
            colorText[] = {0.60,0.60,0.60,1};
            sizeEx = 0.017;
        };

        class RemoveStamina : RscCheckbox
        {
            idc = 1001;
            x = 0.665;
            y = 0.355;
            w = 0.040;
            h = 0.040;
        };

        class RemoveFatigueLabel : RscText
        {
            idc = -1;
            x = 0.295;
            y = 0.435;
            w = 0.32;
            h = 0.040;
            text = "REMOVE FATIGUE";
            colorText[] = {1,1,1,1};
            sizeEx = 0.027;
            font = "PuristaMedium";
        };

        class RemoveFatigueDesc : RscText
        {
            idc = -1;
            x = 0.295;
            y = 0.470;
            w = 0.32;
            h = 0.029;
            text = "Disable fatigue effects";
            colorText[] = {0.60,0.60,0.60,1};
            sizeEx = 0.019;
        };

        class RemoveFatigue : RscCheckbox
        {
            idc = 1002;
            x = 0.665;
            y = 0.435;
            w = 0.040;
            h = 0.040;
        };

        class NoWeaponSwayLabel : RscText
        {
            idc = -1;
            x = 0.295;
            y = 0.515;
            w = 0.32;
            h = 0.040;
            text = "NO WEAPON SWAY";
            colorText[] = {1,1,1,1};
            sizeEx = 0.027;
            font = "PuristaMedium";
        };

        class NoWeaponSwayDesc : RscText
        {
            idc = -1;
            x = 0.295;
            y = 0.550;
            w = 0.32;
            h = 0.029;
            text = "Maximum aim stability";
            colorText[] = {0.60,0.60,0.60,1};
            sizeEx = 0.019;
        };

        class NoWeaponSway : RscCheckbox
        {
            idc = 1003;
            x = 0.665;
            y = 0.515;
            w = 0.040;
            h = 0.040;
        };

        class AffectAI_Label : RscText
        {
            idc = -1;
            x = 0.295;
            y = 0.595;
            w = 0.32;
            h = 0.040;
            text = "AFFECT AI TEAMMATES";
            colorText[] = {1,1,1,1};
            sizeEx = 0.027;
            font = "PuristaMedium";
        };

        class AffectAIDesc : RscText
        {
            idc = -1;
            x = 0.295;
            y = 0.630;
            w = 0.32;
            h = 0.029;
            text = "Apply settings to group AI";
            colorText[] = {0.60,0.60,0.60,1};
            sizeEx = 0.019;
        };

        class AffectAI : RscCheckbox
        {
            idc = 1004;
            x = 0.665;
            y = 0.595;
            w = 0.040;
            h = 0.040;
        };

        class ReapplyRespawnLabel : RscText
        {
            idc = -1;
            x = 0.295;
            y = 0.675;
            w = 0.32;
            h = 0.040;
            text = "REAPPLY ON RESPAWN";
            colorText[] = {1,1,1,1};
            sizeEx = 0.027;
            font = "PuristaMedium";
        };

        class ReapplyRespawnDesc : RscText
        {
            idc = -1;
            x = 0.295;
            y = 0.710;
            w = 0.32;
            h = 0.029;
            text = "Restore settings after death";
            colorText[] = {0.60,0.60,0.60,1};
            sizeEx = 0.019;
        };

        class ReapplyRespawn : RscCheckbox
        {
            idc = 1005;
            x = 0.665;
            y = 0.675;
            w = 0.040;
            h = 0.040;
        };

        class Save : RscButton
        {
            idc = 2001;
            x = 0.295;
            y = 0.750;
            w = 0.18;
            h = 0.050;
            text = "SAVE SETTINGS";
            colorText[] = {1,1,1,1};
            colorBackground[] = {0.55,0.34,0.05,1};
            colorBackgroundActive[] = {0.72,0.48,0.08,1};
            colorFocused[] = {1,0.88,0.45,1};
            sizeEx = 0.021;
            font = "PuristaMedium";
            action = "call X5_fnc_saveSettings;";
        };

        class Cancel : RscButton
        {
            idc = 2002;
            x = 0.485;
            y = 0.750;
            w = 0.18;
            h = 0.050;
            text = "CANCEL";
            colorText[] = {0.85,0.85,0.85,1};
            colorBackground[] = {0.12,0.12,0.12,1};
            colorBackgroundActive[] = {0.22,0.22,0.22,1};
            sizeEx = 0.021;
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
