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
class RscSlider;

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
            x = 0.235;
            y = 0.105;
            w = 0.53;
            h = 0.810;
            colorBackground[] = {0,0,0,0.45};
        };

        class Background : RscText
        {
            idc = -1;
            x = 0.245;
            y = 0.115;
            w = 0.51;
            h = 0.790;
            colorBackground[] = {0.015,0.015,0.015,0.96};
        };

        class Header : RscText
        {
            idc = -1;
            x = 0.245;
            y = 0.115;
            w = 0.51;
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
            x = 0.635;
            y = 0.115;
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
            x = 0.275;
            y = 0.210;
            w = 0.45;
            h = 0.040;
            text = "GAMEPLAY SETTINGS";
            colorText[] = {1,0.72,0.25,1};
            sizeEx = 0.027;
            font = "PuristaMedium";
        };

        class Row1 : RscText
        {
            idc = -1;
            x = 0.265;
            y = 0.265;
            w = 0.47;
            h = 0.065;
            colorBackground[] = {0.08,0.08,0.08,1};
        };

        class Row2 : RscText
        {
            idc = -1;
            x = 0.265;
            y = 0.335;
            w = 0.47;
            h = 0.065;
            colorBackground[] = {0.055,0.055,0.055,1};
        };

        class Row3 : RscText
        {
            idc = -1;
            x = 0.265;
            y = 0.405;
            w = 0.47;
            h = 0.065;
            colorBackground[] = {0.08,0.08,0.08,1};
        };

        class Row4 : RscText
        {
            idc = -1;
            x = 0.265;
            y = 0.475;
            w = 0.47;
            h = 0.065;
            colorBackground[] = {0.055,0.055,0.055,1};
        };

        class Row5 : RscText
        {
            idc = -1;
            x = 0.265;
            y = 0.545;
            w = 0.47;
            h = 0.065;
            colorBackground[] = {0.08,0.08,0.08,1};
        };

        class Row6 : RscText
        {
            idc = -1;
            x = 0.265;
            y = 0.615;
            w = 0.47;
            h = 0.065;
            colorBackground[] = {0.055,0.055,0.055,1};
        };

        class Row7 : RscText
        {
            idc = -1;
            x = 0.265;
            y = 0.685;
            w = 0.47;
            h = 0.065;
            colorBackground[] = {0.08,0.08,0.08,1};
        };

        class Row8 : RscText
        {
            idc = -1;
            x = 0.265;
            y = 0.755;
            w = 0.47;
            h = 0.065;
            colorBackground[] = {0.055,0.055,0.055,1};
        };

        class Footer : RscText
        {
            idc = -1;
            x = 0.265;
            y = 0.825;
            w = 0.47;
            h = 0.030;
            text = "Settings are saved to your Arma 3 profile.";
            colorText[] = {0.55,0.55,0.55,1};
            sizeEx = 0.018;
            align = "center";
        };
    };

    class controls
    {
        class RemoveStaminaLabel : RscText
        {
            idc = -1;
            x = 0.285;
            y = 0.273;
            w = 0.32;
            h = 0.035;
            text = "REMOVE STAMINA";
            colorText[] = {1,1,1,1};
            sizeEx = 0.025;
            font = "PuristaMedium";
        };

        class RemoveStaminaDesc : RscText
        {
            idc = -1;
            x = 0.285;
            y = 0.302;
            w = 0.32;
            h = 0.025;
            text = "Disable stamina drain";
            colorText[] = {0.60,0.60,0.60,1};
            sizeEx = 0.016;
        };

        class RemoveStamina : RscCheckbox
        {
            idc = 1001;
            x = 0.690;
            y = 0.278;
            w = 0.035;
            h = 0.035;
        };

        class RemoveFatigueLabel : RscText
        {
            idc = -1;
            x = 0.285;
            y = 0.343;
            w = 0.32;
            h = 0.035;
            text = "REMOVE FATIGUE";
            colorText[] = {1,1,1,1};
            sizeEx = 0.025;
            font = "PuristaMedium";
        };

        class RemoveFatigueDesc : RscText
        {
            idc = -1;
            x = 0.285;
            y = 0.372;
            w = 0.32;
            h = 0.025;
            text = "Disable fatigue effects";
            colorText[] = {0.60,0.60,0.60,1};
            sizeEx = 0.016;
        };

        class RemoveFatigue : RscCheckbox
        {
            idc = 1002;
            x = 0.690;
            y = 0.348;
            w = 0.035;
            h = 0.035;
        };

        class NoWeaponSwayLabel : RscText
        {
            idc = -1;
            x = 0.285;
            y = 0.413;
            w = 0.32;
            h = 0.035;
            text = "NO WEAPON SWAY";
            colorText[] = {1,1,1,1};
            sizeEx = 0.025;
            font = "PuristaMedium";
        };

        class NoWeaponSwayDesc : RscText
        {
            idc = -1;
            x = 0.285;
            y = 0.442;
            w = 0.32;
            h = 0.025;
            text = "Maximum aim stability";
            colorText[] = {0.60,0.60,0.60,1};
            sizeEx = 0.016;
        };

        class NoWeaponSway : RscCheckbox
        {
            idc = 1003;
            x = 0.690;
            y = 0.418;
            w = 0.035;
            h = 0.035;
        };

        class AffectAI_Label : RscText
        {
            idc = -1;
            x = 0.285;
            y = 0.483;
            w = 0.32;
            h = 0.035;
            text = "AFFECT AI TEAMMATES";
            colorText[] = {1,1,1,1};
            sizeEx = 0.025;
            font = "PuristaMedium";
        };

        class AffectAIDesc : RscText
        {
            idc = -1;
            x = 0.285;
            y = 0.512;
            w = 0.32;
            h = 0.025;
            text = "Apply settings to group AI";
            colorText[] = {0.60,0.60,0.60,1};
            sizeEx = 0.016;
        };

        class AffectAI : RscCheckbox
        {
            idc = 1004;
            x = 0.690;
            y = 0.488;
            w = 0.035;
            h = 0.035;
        };

        class ReapplyRespawnLabel : RscText
        {
            idc = -1;
            x = 0.285;
            y = 0.553;
            w = 0.32;
            h = 0.035;
            text = "REAPPLY ON RESPAWN";
            colorText[] = {1,1,1,1};
            sizeEx = 0.025;
            font = "PuristaMedium";
        };

        class ReapplyRespawnDesc : RscText
        {
            idc = -1;
            x = 0.285;
            y = 0.582;
            w = 0.32;
            h = 0.025;
            text = "Restore settings after death";
            colorText[] = {0.60,0.60,0.60,1};
            sizeEx = 0.016;
        };

        class ReapplyRespawn : RscCheckbox
        {
            idc = 1005;
            x = 0.690;
            y = 0.558;
            w = 0.035;
            h = 0.035;
        };

        class EarplugsVolumeLabel : RscText
        {
            idc = -1;
            x = 0.285;
            y = 0.623;
            w = 0.25;
            h = 0.035;
            text = "EARPLUG VOLUME";
            colorText[] = {1,1,1,1};
            sizeEx = 0.025;
            font = "PuristaMedium";
        };

        class EarplugsVolumeDesc : RscText
        {
            idc = -1;
            x = 0.285;
            y = 0.652;
            w = 0.25;
            h = 0.025;
            text = "0% = silent / 100% = normal";
            colorText[] = {0.60,0.60,0.60,1};
            sizeEx = 0.016;
        };

        class EarplugsVolume : RscSlider
        {
            idc = 1101;
            x = 0.545;
            y = 0.630;
            w = 0.155;
            h = 0.035;
        };

        class EarplugsFadeLabel : RscText
        {
            idc = -1;
            x = 0.285;
            y = 0.693;
            w = 0.25;
            h = 0.035;
            text = "EARPLUG FADE";
            colorText[] = {1,1,1,1};
            sizeEx = 0.025;
            font = "PuristaMedium";
        };

        class EarplugsFadeDesc : RscText
        {
            idc = -1;
            x = 0.285;
            y = 0.722;
            w = 0.25;
            h = 0.025;
            text = "Fade duration: 0.5 - 5 sec";
            colorText[] = {0.60,0.60,0.60,1};
            sizeEx = 0.016;
        };

        class EarplugsFade : RscSlider
        {
            idc = 1102;
            x = 0.545;
            y = 0.700;
            w = 0.155;
            h = 0.035;
        };

        class EarplugsNotificationsLabel : RscText
        {
            idc = -1;
            x = 0.285;
            y = 0.763;
            w = 0.32;
            h = 0.035;
            text = "EARPLUG NOTIFICATIONS";
            colorText[] = {1,1,1,1};
            sizeEx = 0.025;
            font = "PuristaMedium";
        };

        class EarplugsNotificationsDesc : RscText
        {
            idc = -1;
            x = 0.285;
            y = 0.792;
            w = 0.32;
            h = 0.025;
            text = "Show fitted / removed messages";
            colorText[] = {0.60,0.60,0.60,1};
            sizeEx = 0.016;
        };

        class EarplugsNotifications : RscCheckbox
        {
            idc = 1006;
            x = 0.690;
            y = 0.768;
            w = 0.035;
            h = 0.035;
        };

        class Save : RscButton
        {
            idc = 2001;
            x = 0.285;
            y = 0.860;
            w = 0.20;
            h = 0.045;
            text = "SAVE SETTINGS";
            colorText[] = {1,1,1,1};
            colorBackground[] = {0.55,0.34,0.05,1};
            colorBackgroundActive[] = {0.72,0.48,0.08,1};
            colorFocused[] = {1,0.88,0.45,1};
            sizeEx = 0.020;
            font = "PuristaMedium";
            action = "call X5_fnc_saveSettings;";
        };

        class Cancel : RscButton
        {
            idc = 2002;
            x = 0.495;
            y = 0.860;
            w = 0.20;
            h = 0.045;
            text = "CANCEL";
            colorText[] = {0.85,0.85,0.85,1};
            colorBackground[] = {0.12,0.12,0.12,1};
            colorBackgroundActive[] = {0.22,0.22,0.22,1};
            sizeEx = 0.020;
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
