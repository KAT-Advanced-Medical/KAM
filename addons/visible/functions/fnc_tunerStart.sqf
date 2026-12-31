#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Starts live placement tuning on a unit. Changes apply to everybody who wears the same uniform, vest
 * or headgear, and are saved in the profile of this player.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call kat_visible_fnc_tunerStart
 *
 * Public: No
 */

params ["_unit"];

call FUNC(tunerStop);

GVAR(tuneUnit) = _unit;
if ((GVAR(propIds) select GVAR(tuneIndex)) == "bandageBodyVest" && {vest _unit == ""}) then {
    GVAR(tuneIndex) = (GVAR(tuneIndex) + 1) % count GVAR(propIds);
};
GVAR(tuneEH) = (findDisplay 46) displayAddEventHandler ["KeyDown", {_this call FUNC(tunerKey)}];

[_unit] call FUNC(updateUnit);
call FUNC(tunerShow);
