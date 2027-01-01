#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Rotates a vector around a unit axis (Rodrigues' formula).
 *
 * Arguments:
 * 0: Vector <ARRAY>
 * 1: Axis, unit length <ARRAY>
 * 2: Angle in degrees <NUMBER>
 *
 * Return Value:
 * Rotated vector <ARRAY>
 *
 * Example:
 * [[0, 1, 0], [0, 0, 1], 90] call kat_visible_fnc_rotate
 *
 * Public: No
 */

params ["_vector", "_axis", "_angle"];

(_vector vectorMultiply cos _angle)
    vectorAdd ((_axis vectorCrossProduct _vector) vectorMultiply sin _angle)
    vectorAdd (_axis vectorMultiply ((_axis vectorDotProduct _vector) * (1 - cos _angle)))
