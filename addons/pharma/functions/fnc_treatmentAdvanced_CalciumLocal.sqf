#include "..\script_component.hpp"
/*
 * Author: Zsombi
 * Local function for Calcium treatment, raises the patient's ionized calcium
 *
 * Arguments:
 * 0: Patient <OBJECT>
 * 1: Body Part <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_patient, "LeftArm"] call kat_pharma_fnc_treatmentAdvanced_CalciumLocal;
 *
 * Public: No
 */

params ["_patient"];

if !(GVAR(calcium)) exitWith {};

private _calcium = _patient getVariable [QGVAR(ionizedCalcium), CALCIUM_DEFAULT];
_patient setVariable [QGVAR(ionizedCalcium), (_calcium + CALCIUM_DOSE) min CALCIUM_MAX, true];
