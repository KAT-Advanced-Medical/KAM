#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Finds the ground or floor at a position.
 *
 * Arguments:
 * 0: Position ASL <ARRAY>
 * 1: Unit to ignore <OBJECT>
 * 2: Prop to ignore <OBJECT>
 *
 * Return Value:
 * 0: Position ASL on the ground <ARRAY>
 * 1: Its normal <ARRAY>
 *
 * Example:
 * [getPosASL player, player, objNull] call kat_visible_fnc_groundSpot
 *
 * Public: No
 */

params ["_position", "_unit", "_prop"];

private _hits = lineIntersectsSurfaces [
    _position vectorAdd [0, 0, 0.5], _position vectorAdd [0, 0, -1.5], _unit, _prop, true, 5, "GEOM", "FIRE"
];
// Not on top of people, bags or other props
private _index = _hits findIf {
    private _object = _x select 2;
    isNull _object || {!(_object isKindOf "CAManBase") && {((boundingBoxReal _object) select 2) > 0.6}}
};
if (_index < 0) exitWith {
    [[_position select 0, _position select 1, getTerrainHeightASL _position], surfaceNormal _position]
};
(_hits select _index) params ["_spot", "_normal"];
if (_normal select 2 < 0.7) then {_normal = [0, 0, 1]}; // hit the side of something
[_spot, _normal]
