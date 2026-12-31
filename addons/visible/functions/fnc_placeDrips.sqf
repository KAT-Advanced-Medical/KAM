#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Places the IV poles, bags and lines of a unit.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Props of the unit, see fnc_updateUnit <HASHMAP>
 * 2: Hoses of the unit <HASHMAP>
 * 3: Result of fnc_getDrips <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject, _props, _hoses, _drips] call kat_visible_fnc_placeDrips
 *
 * Public: No
 */

params ["_unit", "_props", "_hoses", "_shown"];
_shown params ["_onPole", "_drips"];

private _get = {(_props getOrDefault [_this, [objNull]]) select 0};
private _poles = createHashMap;

if (_onPole) then {
    // Next to the shoulder. Stays where it is while the patient only moves slightly
    ([_unit] call FUNC(bodyAxes)) params ["_neck", "", "_right"];
    {
        private _pole = ("ivPole" + _x) call _get;
        if (!isNull _pole) then {
            private _outward = _right vectorMultiply ([1, -1] select (_x == "L"));
            private _place = _neck vectorAdd (_outward vectorMultiply 0.6);
            if (_place distanceSqr (_pole modelToWorldWorld [0, 0, 0]) > 0.0225) then {
                _pole setPosWorld (([_place, _unit, _pole] call FUNC(groundSpot)) select 0);
                _pole setVectorDirAndUp [_outward, [0, 0, 1]];
            };
            _poles set [_x, _pole];
        };
    } forEach ["L", "R"];
};

{
    _x params ["_slot", "_fluid", "_size", "_level", "_ivId"];
    private _bag = (format ["ivBag%1_%2_%3_%4", _slot, _fluid, _size, _level]) call _get;
    private _scale = (_size / 1000) ^ (1 / 3); // 500 ml: 0.8, 250 ml: 0.63
    private _iv = _ivId call _get;
    if (!isNull _bag && {!isNull _iv}) then {
        private _side = _slot select [0, 1];
        private _ground = [];
        if (_onPole) then {
            private _pole = _poles get _side;
            if (isNil "_pole") then {continue};
            if (!isNull attachedTo _bag) then {detach _bag};
            _bag setPosWorld (_pole modelToWorldWorld [[-0.1, 0.1] select ((_slot select [1]) == "1"), 0, 1.02]);
            _bag setVectorDirAndUp [_pole vectorModelToWorld [0, 1, 0], [0, 0, 1]];
            _bag setObjectScale _scale;
            _ground = _pole modelToWorldWorld [0, 0, 0];
        } else {
            if (isNull attachedTo _bag) then {
                // Clipped to the upper chest, in front of the pads
                private _forward = [0.15 + GVAR(fitChest) / 100, 0.21 + GVAR(fitVest) / 100] select (vest _unit != "");
                _bag attachTo [_unit, [[0.11, -0.11] select (_side == "L"), _forward, 0.15], "spine3", true];
                _bag setVectorDirAndUp [[0, 1, 0], [0, 0, 1]];
                _bag setObjectScale _scale;
            };
        };

        private _down = vectorNormalized (if (_onPole) then {_bag vectorModelToWorld [0, 0, -1]} else {_bag vectorModelToWorldVisual [0, 0, -1]});
        (GVAR(hoseEnds) get (["iv", _ivId] select (_ivId == "ioSternal"))) params ["_endPoint", "_endDir"];
        private _bagPos = if (_onPole) then {_bag modelToWorldWorld [0, 0, 0]} else {_bag modelToWorldVisualWorld [0, 0, 0]};
        private _start = _bagPos vectorAdd (_down vectorMultiply (0.31 * _scale));
        private _end = _iv modelToWorldVisualWorld _endPoint;
        private _bend = 0.15 + 0.25 * (_start distance _end);
        // From the chest, bend forwards so that it does not run through the body
        private _startDir = if (_onPole) then {_down} else {
            vectorNormalized (_down vectorAdd ((_bag vectorModelToWorldVisual [0, 1, 0]) vectorMultiply 0.9))
        };
        [
            _hoses,
            format ["line%1_%2", _slot, _fluid],
            _start, _startDir vectorMultiply _bend,
            _end, (vectorNormalized (_iv vectorModelToWorldVisual _endDir)) vectorMultiply (_bend * 0.5),
            _ground
        ] call FUNC(placeHose);
    };
} forEach _drips;
