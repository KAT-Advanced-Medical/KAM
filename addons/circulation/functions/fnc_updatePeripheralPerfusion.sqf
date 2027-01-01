#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Simulates the centralisation of the circulation during blood loss. The body cuts the blood flow to
 * the fingers, so pulse oximeters become unreliable or lose the signal. Called once per vitals cycle
 * on the machine that owns the unit.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Blood volume in liters <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, 4.2] call kat_circulation_fnc_updatePeripheralPerfusion;
 *
 * Public: No
 */

// Smallest error of an unreliable reading in percentage points
#define MINIMUM_ERROR 3

params ["_unit", "_bloodVolume"];

private _error = GET_PULSEOX_ERROR(_unit);

if (!GVAR(centralisation_enable)) exitWith {
    if (_error != 0) then {
        _unit setVariable [QGVAR(pulseOxError), 0, true];
    };
};

private _bloodLoss = 100 * (1 - _bloodVolume / DEFAULT_BLOOD_VOLUME);
private _recoveryStart = _unit getVariable [QGVAR(perfusionRecoveryStart), -1];

// Circulation is sufficient, the signal returns after the recovery time
if (_bloodLoss < GVAR(centralisation_threshold)) exitWith {
    if (_error == 0) exitWith {};

    if (_recoveryStart < 0) then {
        _recoveryStart = CBA_missionTime;
        _unit setVariable [QGVAR(perfusionRecoveryStart), _recoveryStart];
    };

    if (CBA_missionTime - _recoveryStart >= GVAR(centralisation_recoveryTime)) then {
        _unit setVariable [QGVAR(pulseOxError), 0, true];
        _unit setVariable [QGVAR(perfusionRecoveryStart), -1];
    };
};

if (_recoveryStart >= 0) then {
    _unit setVariable [QGVAR(perfusionRecoveryStart), -1];
};

if (CBA_missionTime < (_unit getVariable [QGVAR(nextPerfusionRoll), 0])) exitWith {};
_unit setVariable [QGVAR(nextPerfusionRoll), CBA_missionTime + GVAR(centralisation_rollInterval)];

private _severity = linearConversion [GVAR(centralisation_threshold), GVAR(centralisation_criticalLoss) max (GVAR(centralisation_threshold) + 1), _bloodLoss, 0, 1, true];
private _probability = GVAR(centralisation_probability) * ([1, _severity] select GVAR(centralisation_scaleWithBloodLoss));

private _newError = 0;
if (random 100 < _probability) then {
    // The worse the perfusion, the more often there is no signal at all
    _newError = if (random 100 < _severity * GVAR(centralisation_noSignal)) then {
        PULSEOX_NO_SIGNAL
    } else {
        MINIMUM_ERROR + floor random (GVAR(centralisation_maxError) - MINIMUM_ERROR + 1)
    };
};

if (_newError != _error) then {
    TRACE_3("pulse oximeter error",_unit,_bloodLoss,_newError);
    _unit setVariable [QGVAR(pulseOxError), _newError, true];
};
