#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Attaches a prop to its bone, or repositions it when already attached.
 *
 * The upper arm has no memory point that follows it, so its props name two joints and a
 * point on the inner side instead of a bone. Their frame starts at the first joint:
 * +Z from the second to the first joint, +Y away from the inner side. The torso names two
 * joints and a point on its left and right instead, for +X.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Prop id <STRING>
 * 2: Prop <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject, "kingLT", _prop] call kat_visible_fnc_place
 *
 * Public: No
 */

params ["_unit", "_id", "_prop"];
(GVAR(props) get _id) params ["_model", "_bone"];

// Tanks, hoses, IV poles, bags and lines: see fnc_placeOxygen and fnc_placeDrips
if (_bone isEqualTo "ground") exitWith {};

([_unit, _id] call FUNC(getFit)) params ["_position", "_dir", "_up", "_scale"];

// Sliders in the settings: things around a limb or the torso get wider, others move away from the skin
private _group = GVAR(fitGroups) get _id;
if (!isNil "_group") then {
    _group params ["_setting", "_radius"];
    if (_setting == QGVAR(fitChest) && {vest _unit != ""}) then {_setting = QGVAR(fitVest)};
    private _extra = (missionNamespace getVariable [_setting, 0]) / 100;
    if (_extra != 0) then {
        if (_radius > 0) then {
            _scale = (_scale * (1 + _extra / _radius)) max 0.1;
        } else {
            _position = _position vectorAdd (_dir vectorMultiply _extra);
        };
    };
};

// Arma puts the origin of models from other KAT components either in their centre or where the file has it, depending
// on whether the item (e.g. in a backpack) loaded the model first. Positions are for the centre.
if !(QPATHTOF_MODEL(data) in _model) then {
    _prop setObjectScale 1;
    (boundingBoxReal _prop) params ["_min", "_max"];
    ((_min vectorAdd _max) vectorMultiply (0.5 * _scale)) params ["_right", "_forward", "_upward"];
    _position = _position
        vectorDiff ((_dir vectorCrossProduct _up) vectorMultiply _right)
        vectorDiff (_dir vectorMultiply _forward)
        vectorDiff (_up vectorMultiply _upward);
};

if (_bone isEqualType []) then {
    private _points = _bone apply {_unit selectionPosition [_x, "Memory"]};
    private _missing = [0, 0, 0] in _points;
    if (isObjectHidden _prop isNotEqualTo _missing) then {_prop hideObject _missing};
    if (_missing) exitWith {};

    _points params ["_start", "_end", "_inner", "_rightSide"];
    private _z = vectorNormalized (_start vectorDiff _end);
    private _y = if (isNil "_rightSide") then {_start vectorDiff _inner} else {_z vectorCrossProduct (_rightSide vectorDiff _inner)};
    _y = vectorNormalized (_y vectorDiff (_z vectorMultiply (_y vectorDotProduct _z)));
    private _x = _y vectorCrossProduct _z;
    private _toModel = {
        params ["_a", "_b", "_c"];
        (_x vectorMultiply _a) vectorAdd (_y vectorMultiply _b) vectorAdd (_z vectorMultiply _c)
    };
    _prop attachTo [_unit, _start vectorAdd (_position call _toModel)];
    _dir = _dir call _toModel;
    _up = _up call _toModel;
} else {
    _prop attachTo [_unit, _position, _bone, true];
};

_prop setVectorDirAndUp [_dir, _up];
// Last, because changing the orientation resets the scale
_prop setObjectScale _scale;
