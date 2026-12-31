#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Places AEDs that a medic uses from the inventory next to the patient, and connects the cables.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Props of the unit, see fnc_updateUnit <HASHMAP>
 * 2: Hoses of the unit <HASHMAP>
 * 3: Result of fnc_getMonitors <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject, _props, _hoses, _devices] call kat_visible_fnc_placeMonitors
 *
 * Public: No
 */

params ["_unit", "_props", "_hoses", "_devices"];

{
    _x params ["_provider", "_class", "_propId", "_side", "_connected"];
    private _device = _provider;
    private _asProp = _propId != "";

    if (_asProp) then {
        private _entry = _props getOrDefault [_propId, [objNull]];
        _device = _entry select 0;
        if (isNull _device) exitWith {};

        ([_unit] call FUNC(bodyAxes)) params ["_neck", "_along", "_right"];
        // Stays where it is while the patient only moves slightly
        (_entry param [1, []]) params [["_before", [0, 0, 0]], ["_sign", 0]];
        if (_side != "") then {_sign = [1, -1] select (_side == "L")};
        // Pads only: on the side away from the medic
        if (_sign == 0) then {
            _sign = [1, -1] select ((_right vectorDotProduct (getPosASL _provider vectorDiff _neck)) > 0);
        };
        // Beside the waist, clear of an IV pole. A second device goes next to the legs
        private _place = _neck
            vectorAdd (_along vectorMultiply ([-0.5, -1.1] select (_forEachIndex > 0)))
            vectorAdd (_right vectorMultiply (0.85 * _sign));
        if (_place distanceSqr _before > 0.04) then {
            _entry set [1, [_place, _sign]];
            ([_place, _unit, _device] call FUNC(groundSpot)) params ["_spot", "_normal"];
            // Screen towards the patient
            private _dir = _right vectorMultiply -_sign;
            _device setPosWorld _spot;
            _device setVectorDirAndUp [vectorNormalized (_dir vectorDiff (_normal vectorMultiply (_dir vectorDotProduct _normal))), _normal];
            // Centre of the underside on the spot, wherever the origin of the model is
            (boundingBoxReal _device) params ["_min", "_max"];
            private _bottom = (_min vectorAdd _max) vectorMultiply 0.5;
            _bottom set [2, _min select 2];
            _device setPosWorld (_spot vectorAdd (_spot vectorDiff (_device modelToWorldWorld _bottom)));
        };
    };
    if (isNull _device) then {continue};

    private _onMedic = _device isKindOf "CAManBase";
    private _ground = [];
    private _shift = [0, 0, 0];
    private _model = GVAR(monitorModels) get _class;
    if (isNil "_model") then {continue};
    _model params ["_centre", "_points"];
    if (!_onMedic) then {
        // Arma can load a model with its origin in the centre instead, see fnc_place
        (boundingBoxReal _device) params ["_min", "_max"];
        _shift = ((_min vectorAdd _max) vectorMultiply 0.5) vectorDiff _centre;
        // Not when it is carried or stands higher than the patient
        _ground = if (_asProp) then {_device modelToWorldWorld _shift} else {_device modelToWorldVisualWorld _shift};
        if (!isNull attachedTo _device || {abs ((_ground select 2) - (getPosASL _unit select 2)) > 0.4}) then {_ground = []};
    };

    private _normal = if (_asProp) then {_device vectorModelToWorld [0, 0, 1]} else {_device vectorModelToWorldVisual [0, 0, 1]};
    {
        private _part = (_props getOrDefault [_x, [objNull]]) select 0;
        (GVAR(hoseEnds) get (_x select [0, 3])) params ["_partPoint", "_partDir"];
        if (!isNull _part && {("cable_" + _x) in _hoses}) then {
            private _start = if (_onMedic) then {
                _device modelToWorldVisualWorld (_device selectionPosition ["pelvis", "Memory"])
            } else {
                private _point = (_points get _x) vectorAdd _shift;
                if (_asProp) then {_device modelToWorldWorld _point} else {_device modelToWorldVisualWorld _point}
            };
            private _end = _part modelToWorldVisualWorld _partPoint;
            private _bend = 0.1 + 0.2 * (_start distance _end);
            private _startDir = [0, 1, -0.1] vectorMultiply (_bend min 0.5);
            private _endDir = (vectorNormalized (_part vectorModelToWorldVisual _partDir)) vectorMultiply (_bend min 0.35);
            // Pads of a lying patient: upwards and towards the feet. The pads themselves face sideways,
            // which would make a sharp turn
            if ("pad" in _x && {(_end select 2) - (getPosASL _unit select 2) < 0.6}) then {
                private _chest = _unit modelToWorldVisualWorld (_unit selectionPosition ["spine3", "Memory"]);
                private _down = vectorNormalized ((_unit modelToWorldVisualWorld (_unit selectionPosition ["pelvis", "Memory"])) vectorDiff _chest);
                private _across = vectorNormalized (_down vectorCrossProduct [0, 0, 1]);
                if (((_end vectorDiff _chest) vectorDotProduct _across) * ((_start vectorDiff _chest) vectorDotProduct _across) < 0) then {
                    // On the far side: over the chest
                    _startDir = [0, 0.4, 0.4];
                    _endDir = (_down vectorMultiply 0.25) vectorAdd [0, 0, 0.4];
                } else {
                    _endDir = (_down vectorMultiply 0.2) vectorAdd [0, 0, 0.15];
                };
            };
            [
                _hoses,
                "cable_" + _x,
                _start, if (_asProp) then {_device vectorModelToWorld _startDir} else {_device vectorModelToWorldVisual _startDir},
                _end, _endDir,
                _ground, _normal
            ] call FUNC(placeHose);
        };
    } forEach _connected;
} forEach _devices;
