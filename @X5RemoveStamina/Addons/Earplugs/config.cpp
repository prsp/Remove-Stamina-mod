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

class RscPicture;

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

            class showNotification
            {
            };
        };
    };
};

class RscTitles
{
    class X5_Earplugs_Fitted
    {
        idd = -1;
        duration = 2;
        fadeIn = 0.15;
        fadeOut = 0.30;

        class controls
        {
            class Notification : RscPicture
            {
                idc = -1;
                style = 48;
                text = "\Earplugs\images\earplugs_fitted.paa";
                x = 0.32;
                y = 0.39;
                w = 0.36;
                h = 0.12;
            };
        };
    };

    class X5_Earplugs_Removed
    {
        idd = -1;
        duration = 2;
        fadeIn = 0.15;
        fadeOut = 0.30;

        class controls
        {
            class Notification : RscPicture
            {
                idc = -1;
                style = 48;
                text = "\Earplugs\images\earplugs_removed.paa";
                x = 0.32;
                y = 0.39;
                w = 0.36;
                h = 0.12;
            };
        };
    };
};
