#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Horizontal axes of a lying unit.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * 0: Neck ASL <ARRAY>
 * 1: Direction from the pelvis to the neck <ARRAY>
 * 2: Direction to the unit's right, whether it lies on the back or on the stomach <ARRAY>
 *
 * Example:
 * [cursorObject] call kat_visible_fnc_bodyAxes
 *
 * Public: No
 */

params ["_unit"];

private _neck = _unit modelToWorldVisualWorld (_unit selectionPosition ["neck", "Memory"]);
private _along = _neck vectorDiff (_unit modelToWorldVisualWorld (_unit selectionPosition ["pelvis", "Memory"]));
_along set [2, 0];
_along = vectorNormalized _along;
private _right = vectorNormalized (_along vectorCrossProduct [0, 0, 1]);
private _shoulders = (_unit selectionPosition ["rightshoulder", "Memory"]) vectorDiff (_unit selectionPosition ["leftshoulder", "Memory"]);
if ((_unit vectorModelToWorldVisual _shoulders) vectorDotProduct _right < 0) then {_right = _right vectorMultiply -1};
[_neck, _along, _right]
