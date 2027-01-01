#include "..\script_component.hpp"
/*
 * Author: MiszczuZPolski
 * Local callback for fully healing a patient.
 *
 * Arguments:
 * 0: Patient <OBJECT>
 * 1: Heal airway burns <BOOL> (default: true)
 *
 * Return Value:
 * None
 *
 * Example:
 * [player] call kat_airway_fnc_fullHealLocal
 *
 * Public: No
 */

params ["_patient", ["_healBurns", true]];
TRACE_1("fullHealLocal",_patient);

_patient setVariable [QGVAR(airway_item), "", true];
_patient setVariable [QGVAR(airway), false, true];
_patient setVariable [QGVAR(clearedTime), 0, true];
_patient setVariable [QGVAR(obstruction), false, true];
_patient setVariable [QGVAR(occluded), false, true];
_patient setVariable [QGVAR(overstretch), false, true];
_patient setVariable [QGVAR(recovery), false, true];
_patient setVariable [QGVAR(wasOccluded), false];
_patient setVariable [QGVAR(placement), AIRWAY_PLACEMENT_CORRECT, true];
_patient setVariable [QGVAR(placementConfirmed), false, true];

if (_healBurns) then {
    _patient setVariable [QGVAR(burnSeverity), 0, true];
    _patient setVariable [QGVAR(nextBurnRoll), 0];
};
