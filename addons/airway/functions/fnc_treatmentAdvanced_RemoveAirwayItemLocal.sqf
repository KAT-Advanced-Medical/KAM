#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * Removing Guedeltubus & KingLT
 *
 * Arguments:
 * 0: Medic <OBJECT>
 * 1: Patient <OBJECT>
 * 2: Item <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, cursorTarget, "Larynxtubus"] call kat_airway_fnc_treatmentAdvanced_RemoveAirwayItemLocal;
 *
 * Public: No
 */

params ["_medic", "_patient", "_item"];

_patient setVariable [QGVAR(airway_item), "", true];
_patient setVariable [QGVAR(airway), false, true];
_patient setVariable [QGVAR(placement), AIRWAY_PLACEMENT_CORRECT, true];
_patient setVariable [QGVAR(placementConfirmed), false, true];
[_patient, "quick_view", LSTRING(checkPlacement_log)] call EFUNC(circulation,removeLog);
_patient call FUNC(handleAirway);

if (_item isEqualTo "Larynxtubus") then {
    _patient call FUNC(handlePuking);
};

if !(GVAR(ReusableAirwayItems)) exitWith {};

if (_item isEqualTo "Larynxtubus") then {
    [_medic, "kat_larynx"] call ACEFUNC(common,addToInventory);
} else {
    [_medic, "kat_guedel"] call ACEFUNC(common,addToInventory);
};
