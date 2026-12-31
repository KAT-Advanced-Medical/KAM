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

// Fire deals damage continuously, so only one roll is made per interval
#define BURN_ROLL_INTERVAL 10
// Lung injury caused by the most severe airway burn
#define BURN_LUNG_INJURY_FACTOR 0.5

params ["_unit", "", "", "_typeOfDamage"];

if (!GVAR(burn_enable) || {_typeOfDamage != "burn"} || {!local _unit} || {!alive _unit}) exitWith {};
if (CBA_missionTime < (_unit getVariable [QGVAR(nextBurnRoll), 0])) exitWith {};

_unit setVariable [QGVAR(nextBurnRoll), CBA_missionTime + BURN_ROLL_INTERVAL];

if (random 100 >= GVAR(probability_inhalationInjury)) exitWith {};

private _severity = ((_unit getVariable [QGVAR(burnSeverity), 0]) + 0.2 + random 0.3) min 1;
_unit setVariable [QGVAR(burnSeverity), _severity, true];
TRACE_2("inhalation injury",_unit,_severity);

[QEGVAR(breathing,setLungInjury), [_unit, _severity * BURN_LUNG_INJURY_FACTOR, "smoke"]] call CBA_fnc_localEvent;
