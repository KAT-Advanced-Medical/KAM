#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Deletes all props of a patient.
 *
 * Arguments:
 * 0: Key in GVAR(patients) <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [hashValue cursorObject] call kat_visible_fnc_remove
 *
 * Public: No
 */

params ["_key"];

private _patient = GVAR(patients) deleteAt _key;
if (isNil "_patient") exitWith {};
_patient params ["", "_props", "_hoses"];
{deleteVehicle (_y select 0)} forEach _props;
{{deleteVehicle _x} forEach (_y select 0)} forEach _hoses;
