#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Lays the oxygen tank on the ground next to the patient's head and runs the hose from it to the BVM.
 *
 * Arguments:
 * 0: Patient <OBJECT>
 * 1: Props of the patient, see fnc_updateUnit <HASHMAP>
 * 2: Hoses of the patient <HASHMAP>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject, _props, _hoses] call kat_visible_fnc_placeOxygen
 *
 * Public: No
 */

params ["_unit", "_props", "_hoses"];

private _tankId = ["tank150", "tank300"] select ("tank300" in _props);
private _bvmId = ["bvmMaskOxygen", "bvmTubeOxygen"] select ("bvmTubeOxygen" in _props);
private _tank = (_props getOrDefault [_tankId, [objNull]]) select 0;
private _bvm = (_props getOrDefault [_bvmId, [objNull]]) select 0;
if (isNull _tank || {isNull _bvm}) exitWith {};

// Tank, parallel to the body. Stays where it is while the patient only moves slightly
private _head = _unit modelToWorldVisualWorld (_unit selectionPosition ["neck", "Memory"]);
private _along = _head vectorDiff (_unit modelToWorldVisualWorld (_unit selectionPosition ["pelvis", "Memory"]));
_along set [2, 0];
if (vectorMagnitudeSqr _along < 0.0025) then {
    // Upright unit: use facing direction instead of neck-to-pelvis
    _along = _unit vectorModelToWorldVisual [0, 1, 0];
    _along set [2, 0];
    if (vectorMagnitudeSqr _along < 0.0001) then {_along = [0, 1, 0]};
};
_along = vectorNormalized _along;
private _side = (_unit getVariable [QGVAR(bvm), ["", 1]]) select 1;
private _place = _head vectorAdd (_along vectorMultiply 0.15)
    vectorAdd ((_along vectorCrossProduct [0, 0, 1]) vectorMultiply (0.34 * _side));

if (_place distanceSqr (_tank modelToWorldWorld [0, 0, 0]) > 0.0144) then {
    ([_place, _unit, _tank] call FUNC(groundSpot)) params ["_spot", "_normal"];
    _place = _spot;
    _tank setPosWorld _place;
    _tank setVectorDirAndUp [_normal, vectorNormalized (_along vectorDiff (_normal vectorMultiply (_along vectorDotProduct _normal)))];
};

(GVAR(hoseEnds) get _tankId) params ["_startPoint", "_startDir"];
(GVAR(hoseEnds) get _bvmId) params ["_endPoint", "_endDir"];
[
    _hoses,
    "hose",
    _tank modelToWorldWorld _startPoint,
    (_tank vectorModelToWorld _startDir) vectorMultiply 0.25,
    _bvm modelToWorldVisualWorld _endPoint,
    (_bvm vectorModelToWorldVisual _endDir) vectorMultiply 0.25,
    _tank modelToWorldWorld [0, 0, 0],
    _tank vectorModelToWorld [0, 1, 0]
] call FUNC(placeHose);
