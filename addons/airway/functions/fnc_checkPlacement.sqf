#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Assesses the placement of a King LT. Anything but a tube in the oesophagus counts as confirmed afterwards.
 *
 * Arguments:
 * 0: Medic <OBJECT>
 * 1: Patient <OBJECT>
 * 2: Show the result to the medic <BOOL> (default: true)
 *
 * Return Value:
 * Localized result, empty if there is nothing to assess <STRING>
 *
 * Example:
 * [player, cursorTarget] call kat_airway_fnc_checkPlacement;
 *
 * Public: No
 */

params ["_medic", "_patient", ["_showResult", true]];

if (_patient getVariable [QGVAR(airway_item), ""] isNotEqualTo "Larynxtubus") exitWith {""};

private _placement = GET_AIRWAY_PLACEMENT(_patient);

if (_placement == AIRWAY_PLACEMENT_CORRECT && {!GVAR(incorrectPlacement_enable)} && {!GVAR(leak_enable)} && {!GVAR(requireConfirmation)}) exitWith {""};

private _result = switch (_placement) do {
    case AIRWAY_PLACEMENT_INCORRECT: {LSTRING(Placement_Incorrect)};
    case AIRWAY_PLACEMENT_LEAK: {LSTRING(Placement_Leak)};
    default {LSTRING(Placement_Correct)};
};

if (_placement != AIRWAY_PLACEMENT_INCORRECT) then {
    _patient setVariable [QGVAR(placementConfirmed), true, true];
};

[_patient, "quick_view", LSTRING(checkPlacement_log)] call EFUNC(circulation,removeLog);
[_patient, "quick_view", LSTRING(checkPlacement_log), [[_medic] call ACEFUNC(common,getName), _result]] call ACEFUNC(medical_treatment,addToLog);

_result = localize _result;

if (_showResult) then {
    [_result, 2, _medic, 14] call ACEFUNC(common,displayTextStructured);
};

_result
