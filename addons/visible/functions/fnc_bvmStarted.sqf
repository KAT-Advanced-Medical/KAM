#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Shares which type of BVM a medic started to use, because kat_breathing does not. Runs on the medic's
 * client for every finished ACE treatment. A plain BVM is the default and sends nothing.
 *
 * Arguments:
 * 0: Medic <OBJECT>
 * 1: Patient <OBJECT>
 * 2: Body part <STRING>
 * 3: Treatment <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, cursorObject, "Head", "UsePocketBVM"] call kat_visible_fnc_bvmStarted
 *
 * Public: No
 */

params ["_medic", "_patient", "", "_treatment"];

private _name = toLowerANSI _treatment;
private _type = switch (_name) do {
    case "usepocketbvm": {"pocket"};
    case "usebvmportableoxygen": {
        // Same choice as kat_breathing_fnc_useBVM: the last non-empty tank, of the preferred size if one is set
        private _preferred = _medic getVariable [QEGVAR(breathing,oxygenTankPreferred), ""];
        private _sizes = [[_preferred], ["kat_oxygenTank_150", "kat_oxygenTank_300"]] select (_preferred == "");
        private _tanks = (magazinesAmmo _medic) select {(_x select 1) > 0 && {(_x select 0) in _sizes}};
        if (_tanks isEqualTo []) exitWith {""};
        ["tank150", "tank300"] select (((_tanks select -1) select 0) == "kat_oxygenTank_300")
    };
    default {""};
};
if (_type == "") exitWith {
    // Clear stale type from a medic who disconnected mid-BVM before a plain BVM starts
    if (_name == "usebvm" && {!isNil {_patient getVariable QGVAR(bvm)}}) then {
        _patient setVariable [QGVAR(bvm), nil, true];
    };
};

// Put the tank on the side of the patient that is away from the medic
private _along = (_patient selectionPosition "neck") vectorDiff (_patient selectionPosition "pelvis");
private _right = (_patient vectorModelToWorldVisual _along) vectorCrossProduct [0, 0, 1];
private _side = [1, -1] select ((_right vectorDotProduct (getPosASL _medic vectorDiff getPosASL _patient)) > 0);
private _value = [_type, _side, diag_tickTime];
_patient setVariable [QGVAR(bvm), _value, true];

// Wait for kat_breathing_BVMInUse to arrive (may be set via remote event in MP) before watching for it to end
private _deadline = diag_tickTime + 5;
[
    {
        params ["_patient", "_value", "_deadline"];
        isNull _patient
            || {(_patient getVariable [QGVAR(bvm), []]) isNotEqualTo _value}
            || {_patient getVariable [QEGVAR(breathing,BVMInUse), false]}
            || {diag_tickTime > _deadline}
    },
    {
        params ["_patient", "_value"];
        if (isNull _patient || {(_patient getVariable [QGVAR(bvm), []]) isNotEqualTo _value}) exitWith {};
        [
            {
                params ["_patient", "_value"];
                isNull _patient
                    || {(_patient getVariable [QGVAR(bvm), []]) isNotEqualTo _value}
                    || {!(_patient getVariable [QEGVAR(breathing,BVMInUse), false])}
            },
            {
                params ["_patient", "_value"];
                if (!isNull _patient && {(_patient getVariable [QGVAR(bvm), []]) isEqualTo _value}) then {
                    _patient setVariable [QGVAR(bvm), nil, true];
                };
            },
            [_patient, _value]
        ] call CBA_fnc_waitUntilAndExecute;
    },
    [_patient, _value, _deadline]
] call CBA_fnc_waitUntilAndExecute;
