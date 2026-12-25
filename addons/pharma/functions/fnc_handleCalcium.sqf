#include "..\script_component.hpp"
/*
 * Author: Zsombi
 * Lowers ionized calcium from transfused blood products (citrate) and slowly brings it back to normal
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Time since last update <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, 1] call kat_pharma_fnc_handleCalcium;
 *
 * Public: No
 */

params ["_unit", "_deltaT"];

if !(GVAR(calcium)) exitWith {};

private _calcium = _unit getVariable [QGVAR(ionizedCalcium), CALCIUM_DEFAULT];
private _citrateVolume = _unit getVariable [QGVAR(citrateVolume), 0];
private _newCalcium = _calcium;

if (_citrateVolume > 0) then {
    _newCalcium = _newCalcium - (_citrateVolume / CALCIUM_DROP_VOLUME) * GVAR(calcium_bloodDrop);
    _unit setVariable [QGVAR(citrateVolume), 0];
};

// Citrate only gets cleared while there is circulation
if (GET_HEART_RATE(_unit) >= 20) then {
    private _recovery = CALCIUM_RECOVERY * _deltaT;
    _newCalcium = _newCalcium + (((CALCIUM_DEFAULT - _newCalcium) max -_recovery) min _recovery);
};

_newCalcium = _newCalcium max CALCIUM_MIN;

if (_newCalcium != _calcium) then {
    _unit setVariable [QGVAR(ionizedCalcium), _newCalcium, (round (_newCalcium * 100)) != (round (_calcium * 100))];
};
