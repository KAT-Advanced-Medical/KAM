#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Rolls for inhalation injury and airway swelling when a unit receives burn damage.
 * Repeated exposure makes the swelling worse.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Damage dealt to each body part (not used) <ARRAY>
 * 2: Shooter (not used) <OBJECT>
 * 3: Type of damage <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, [[0.5, "Head", 0.5]], objNull, "burn"] call kat_airway_fnc_handleBurn;
 *
 * Public: No
 */

params ["_unit", "", "", "_typeOfDamage"];

if (!GVAR(burn_enable) || {_typeOfDamage != "burn"} || {!local _unit} || {!alive _unit}) exitWith {};
if (CBA_missionTime < (_unit getVariable [QGVAR(nextBurnRoll), 0])) exitWith {};

// Fire deals damage continuously, so only one roll is made per interval
_unit setVariable [QGVAR(nextBurnRoll), CBA_missionTime + GVAR(burn_rollInterval)];

if (random 100 >= GVAR(probability_inhalationInjury)) exitWith {};

private _severity = ((_unit getVariable [QGVAR(burnSeverity), 0]) + GVAR(burn_severityGain) / 100 * (0.6 + random 0.8)) min 1;
_unit setVariable [QGVAR(burnSeverity), _severity, true];
TRACE_2("inhalation injury",_unit,_severity);

if (GVAR(burn_lungInjury) > 0) then {
    [QEGVAR(breathing,setLungInjury), [_unit, _severity * GVAR(burn_lungInjury) / 100, "smoke"]] call CBA_fnc_localEvent;
};
