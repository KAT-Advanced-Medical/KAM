#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Returns where initProps.inc.sqf puts a prop on a unit.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Prop id <STRING>
 *
 * Return Value:
 * [position, dir, up, scale] <ARRAY>
 *
 * Example:
 * [cursorObject, "kingLT"] call kat_visible_fnc_defaultFit
 *
 * Public: No
 */

params ["_unit", "_id"];
(GVAR(props) get _id) params ["", "", "_position", "_dir", "_up", "_scale", "_vestPush"];

if (_vestPush != 0 && {vest _unit != ""}) then {
    _position = _position vectorAdd (_dir vectorMultiply _vestPush);
};
[_position, _dir, _up, _scale]
