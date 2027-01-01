#include "script_component.hpp"

ADDON = false;

PREP_RECOMPILE_START;
#include "XEH_PREP.hpp"
PREP_RECOMPILE_END;

#include "initProps.inc.sqf"
#include "initFits.inc.sqf"

GVAR(fitKeys) = createHashMap; // Cache of fnc_fitKey
GVAR(ivVolumes) = createHashMap; // Cache of IV treatment volumes in fnc_getDrips
// Made by the player with the tuner, same format as GVAR(fits)
GVAR(ownFits) = createHashMapFromArray (((profileNamespace getVariable [QGVAR(fits), []]) select {
    (_x select 1) isNotEqualTo []
}) apply {
    [_x select 0, createHashMapFromArray (_x select 1)]
});

GVAR(patients) = createHashMap; // hashValue of unit -> see fnc_updateUnit
GVAR(queue) = []; // Units that fnc_follow still has to check
GVAR(queueOffset) = 0;
GVAR(batch) = 1;
GVAR(followCursor) = 0;
GVAR(newPieces) = 0;
GVAR(unfinished) = false;
GVAR(tuneUnit) = objNull;
GVAR(tuneIndex) = 0;
GVAR(tuneEH) = -1;

#define CBA_SETTINGS_CAT LSTRING(cba_name)
#include "initSettings.inc.sqf"

ADDON = true;
