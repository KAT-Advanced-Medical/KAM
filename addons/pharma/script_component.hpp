#define COMPONENT pharma
#define COMPONENT_BEAUTIFIED Pharma
#include "\x\kat\addons\main\script_mod.hpp"
#include "\x\kat\addons\gui\gui_defines.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE
// #define ENABLE_PERFORMANCE_COUNTERS

#ifdef DEBUG_ENABLED_PHARMA
    #define DEBUG_MODE_FULL
#endif

#ifdef DEBUG_SETTINGS_PHARMA
    #define DEBUG_SETTINGS DEBUG_SETTINGS_PHARMA
#endif

#include "\x\kat\addons\main\script_macros.hpp"

// Ionized calcium in mmol/L
#define CALCIUM_DEFAULT 1.2
#define CALCIUM_MIN 0.4
#define CALCIUM_MAX 1.6
#define CALCIUM_DOSE 0.2
#define CALCIUM_RECOVERY 0.0002
#define CALCIUM_LOW 1.1
#define CALCIUM_CRITICAL 0.9
// Extra bleeding per mmol/L below CALCIUM_LOW, and its upper limit
#define CALCIUM_BLEED_FACTOR 1.5
#define CALCIUM_BLEED_MAX 0.6
// Transfused volume (ml) that the calcium_bloodDrop setting refers to
#define CALCIUM_DROP_VOLUME 500
