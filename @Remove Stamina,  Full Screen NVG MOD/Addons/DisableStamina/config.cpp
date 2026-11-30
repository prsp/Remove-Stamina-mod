#include "BIS_AddonInfo.hpp"
class CfgPatches
{
	class DisableStamina
	{
		units[]={};
		weapons[]={};
		requiredVersion=1;
		requiredAddons[]={"A3_Characters_F_BLUFOR","Extended_EventHandlers","cba_main"};
		author[] = {"XFiRE ARMY"};
	};
};
class Extended_PreInit_EventHandlers
{
	XFIRE_Init="XFIRE_Init_Var = [] execVM ""\DisableStamina\init.sqf""";
};

class cfgWeapons {
	
	class Default;
	class Binocular;
	
	class NVGoggles : Binocular {
		modelOptics = "";
	};
	
	class NVGoggles_INDEP : NVGoggles {
		modelOptics = "";
	};
	
	class NVGoggles_OPFOR : NVGoggles {
		modelOptics = "";
	};
	
    class Integrated_NVG_F : NVGoggles {
		modelOptics = "";
	};

	class Integrated_NVG_TI_0_F : NVGoggles {
		modelOptics = "";
	};

	class Integrated_NVG_TI_1_F : NVGoggles {
		modelOptics = "";
	};
	
	class O_NVGoggles_hex_F :  NVGoggles {
		modelOptics = "";
	};

	class O_NVGoggles_urb_F : NVGoggles {
		modelOptics = "";
	};

	class O_NVGoggles_ghex_F : NVGoggles {
		modelOptics = "";
	};

	class NVGoggles_tna_F : NVGoggles {
		modelOptics = "";
	};
	
	class NVGogglesB_blk_F : NVGoggles {
		modelOptics = "";
	};

	class NVGogglesB_gry_F : NVGoggles {
		modelOptics = "";
	};

};