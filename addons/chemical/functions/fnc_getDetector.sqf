#include "..\script_component.hpp"
/*
 * Author: Andx
 * Returns the chemical detector a unit has assigned. Any CfgWeapons item with
 * `class kat_chemical { detector = 1; };` counts as a detector.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * Detector classname, "" if none <STRING>
 *
 * Example:
 * [player] call kat_chemical_fnc_getDetector
 *
 * Public: No
 */

params ["_unit"];

private _items = assignedItems _unit;
private _index = _items findIf {getNumber (configFile >> "CfgWeapons" >> _x >> QUOTE(ADDON) >> "detector") == 1};

if (_index == -1) exitWith {""};

_items select _index
