#include "..\script_component.hpp"
/*
 * Author: Katalam, edited by MiszczuZPolski, Miss Heda & apo_tle
 * Airway Management for collapsing local
 *
 * Arguments:
 * 0: Medic <OBJECT>
 * 1: Patient <OBJECT>
 * 2: Treatment classname <STRING>
 * 3: Used Item <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, cursorTarget, "Larynxtubus", "kat_larynx"] call kat_airway_fnc_treatmentAdvanced_airwayLocal;
 *
 * Public: No
 */

params ["_medic", "_patient","_classname", "_usedItem"];

if (_patient getVariable [QGVAR(occluded), false]) exitWith {
    [QGVAR(airwayFeedback), [_medic, LLSTRING(AirwayStatus_NotClearForItem)], _medic] call CBA_fnc_targetEvent;
    [_medic, _usedItem] call ACEFUNC(common,addToInventory);
};

// The more swollen a burned airway is, the more likely the insertion fails
private _burnSeverity = _patient getVariable [QGVAR(burnSeverity), 0];
if (GVAR(burn_enable) && {_burnSeverity > 0} && {random 100 >= linearConversion [0, 1, _burnSeverity, 100, GVAR(burn_insertionSuccess), true]}) exitWith {
    [QGVAR(airwayFeedback), [_medic, LLSTRING(Insertion_Failed)], _medic] call CBA_fnc_targetEvent;
    [_medic, _usedItem] call ACEFUNC(common,addToInventory);
    [_patient, "activity", LSTRING(Insertion_Failed_log), [[_medic] call ACEFUNC(common,getName), getText (configFile >> "CfgWeapons" >> _usedItem >> "displayName")]] call ACEFUNC(medical_treatment,addToLog);
};

private _placement = AIRWAY_PLACEMENT_CORRECT;
if (_classname isEqualTo "Larynxtubus") then {
    if (GVAR(incorrectPlacement_enable) && {random 100 < GVAR(probability_incorrectPlacement)}) exitWith {
        _placement = AIRWAY_PLACEMENT_INCORRECT;
    };
    if (GVAR(leak_enable) && {random 100 < GVAR(probability_leak)}) then {
        _placement = AIRWAY_PLACEMENT_LEAK;
    };
};

_patient setVariable [QGVAR(placement), _placement, true];
_patient setVariable [QGVAR(placementConfirmed), false, true];
_patient setVariable [QGVAR(airway), true, true];
if (_placement != AIRWAY_PLACEMENT_INCORRECT) then {
    _patient setVariable [QGVAR(obstruction), false, true];
};
_patient setVariable [QGVAR(airway_item), _classname, true];

if (_classname isEqualTo "Larynxtubus") then {
    private _currentMonitors = _patient getVariable [QEGVAR(breathing,etco2Monitor), []];
    _currentMonitors pushBack _classname;
    _patient setVariable [QEGVAR(breathing,etco2Monitor), _currentMonitors, true];
};

[_patient, _usedItem] call ACEFUNC(medical_treatment,addToTriageCard);
[_patient, "activity", LSTRING(airway_log), [[_medic] call ACEFUNC(common,getName), getText (configFile >> "CfgWeapons" >> _usedItem >> "displayName")]] call ACEFUNC(medical_treatment,addToLog);
