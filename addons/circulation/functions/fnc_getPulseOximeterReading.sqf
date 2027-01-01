#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Returns what a pulse oximeter on a finger of the patient shows. Poor peripheral perfusion can
 * make the reading too low or unavailable, although the patient still has a pulse.
 *
 * Arguments:
 * 0: Patient <OBJECT>
 *
 * Return Value:
 * 0: Pulse rate, 0 without a signal <NUMBER>
 * 1: SpO2, 0 without a signal <NUMBER>
 * 2: Has a signal <BOOL>
 *
 * Example:
 * [cursorTarget] call kat_circulation_fnc_getPulseOximeterReading;
 *
 * Public: No
 */

params ["_patient"];

private _error = GET_PULSEOX_ERROR(_patient);

if (_error == PULSEOX_NO_SIGNAL) exitWith {[0, 0, false]};

[GET_HEART_RATE(_patient), (GET_KAT_SPO2(_patient) - _error) max 0, true]
