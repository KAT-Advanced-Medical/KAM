#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = COMPONENT_NAME;
        requiredVersion = REQUIRED_VERSION;
        units[] = {};
        weapons[] = {};
        magazines[] = {};
        requiredAddons[] = {
            "kat_main",
            "kat_airway",
            "kat_breathing",
            "kat_circulation",
            "kat_pharma",
            "ace_common",
            "ace_interact_menu",
            "ace_medical",
            "ace_medical_damage",
            "ace_medical_treatment",
            "cba_settings"
        };
        author = "AndrejStreicher (DoubleCrossSVK)";
        authors[] = {"AndrejStreicher (DoubleCrossSVK)"};
        url = "https://steamcommunity.com/sharedfiles/filedetails/?id=3864459315";
        VERSION_CONFIG;
    };
};

#include "CfgEventHandlers.hpp"
