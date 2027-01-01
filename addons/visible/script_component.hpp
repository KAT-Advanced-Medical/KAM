#define COMPONENT visible
#define COMPONENT_BEAUTIFIED Visible
#include "\x\kat\addons\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE
// #define ENABLE_PERFORMANCE_COUNTERS

#ifdef DEBUG_ENABLED_VISIBLE
    #define DEBUG_MODE_FULL
#endif

#ifdef DEBUG_SETTINGS_VISIBLE
    #define DEBUG_SETTINGS DEBUG_SETTINGS_VISIBLE
#endif

#include "\x\kat\addons\main\script_macros.hpp"

// Model paths without a leading backslash, as used by createSimpleObject
#define QPATHTOF_MODEL(var1) QUOTE(PATHTOF2_SYS(PREFIX,COMPONENT,var1))
#define QPATHTOEF_MODEL(var1,var2) QUOTE(PATHTOF2_SYS(PREFIX,var1,var2))
