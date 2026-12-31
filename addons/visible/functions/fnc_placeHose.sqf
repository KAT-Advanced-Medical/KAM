#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Forms a hose out of short pieces: a Bezier curve that leaves both ends straight and does not
 * go below the ground. Creates the pieces it needs.
 *
 * Arguments:
 * 0: Hoses of the patient, see fnc_updateUnit <HASHMAP>
 * 1: Id of the hose, see GVAR(hoses) <STRING>
 * 2: Start ASL <ARRAY>
 * 3: Direction in which it leaves the start; longer means a wider bend <ARRAY>
 * 4: End ASL <ARRAY>
 * 5: Same direction for the end <ARRAY>
 * 6: Point on the ground ASL, [] for none <ARRAY>
 * 7: Normal of the ground <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_hoses, "hose", _start, _startDir, _end, _endDir] call kat_visible_fnc_placeHose
 *
 * Public: No
 */

params ["_hoses", "_id", "_start", "_startDir", "_end", "_endDir", ["_ground", []], ["_normal", [0, 0, 1]]];

private _hose = _hoses get _id;
if (isNil "_hose") exitWith {}; // not wanted, e.g. too far away
_hose params ["_pieces", "_used", "_before"];

// Forming it is slow, so only when an end or its tangent has moved
private _curve = [_start, _start vectorAdd _startDir, _end vectorAdd _endDir, _end];
if (_before isNotEqualTo [] && {
    (_curve select 0) distanceSqr (_before select 0) < 0.000016
    && {(_curve select 1) distanceSqr (_before select 1) < 0.000016}
    && {(_curve select 2) distanceSqr (_before select 2) < 0.000016}
    && {(_curve select 3) distanceSqr (_before select 3) < 0.000016}
}) exitWith {};

private _points = [_start];
private _lengths = [0]; // along the curve up to each point
private _total = 0;
private _last = _start;
for "_i" from 1 to 20 do {
    private _next = (_i / 20) bezierInterpolation _curve;
    if (_ground isNotEqualTo []) then {
        private _height = (_next vectorDiff _ground) vectorDotProduct _normal;
        if (_height < 0.005) then {_next = _next vectorAdd (_normal vectorMultiply (0.005 - _height))};
    };
    _total = _total + (_last distance _next);
    _lengths pushBack _total;
    _points pushBack _next;
    _last = _next;
};
if (_total < 0.0001) exitWith {};

// Pieces of equal length, so that the hose has the same thickness everywhere
(GVAR(hoses) get _id) params ["_model", "_pieceLength"];
private _count = (round (_total / _pieceLength)) max 1 min 90;
while {count _pieces < _count && {GVAR(newPieces) > 0}} do {
    _pieces pushBack createSimpleObject [_model, [0, 0, 0], true];
    GVAR(newPieces) = GVAR(newPieces) - 1;
};
if (count _pieces < _count) exitWith {GVAR(unfinished) = true};
_hose set [2, _curve];

// Hide a few spare pieces, delete more than that
while {count _pieces > _count + 5} do {deleteVehicle (_pieces deleteAt (count _pieces - 1))};
if (_count != _used) then {
    for "_i" from (_count min _used) to (((_count max _used) - 1) min (count _pieces - 1)) do {
        (_pieces select _i) hideObject (_i >= _count);
    };
    _hose set [1, _count];
};

private _segment = 0;
private _scale = _total / _count / _pieceLength;
_last = _start;
for "_i" from 1 to _count do {
    private _length = _total * _i / _count;
    while {_segment < 19 && {_lengths select (_segment + 1) < _length}} do {_segment = _segment + 1};
    private _next = vectorLinearConversion [
        _lengths select _segment, _lengths select (_segment + 1), _length,
        _points select _segment, _points select (_segment + 1), true
    ];
    private _dir = _last vectorFromTo _next;
    private _piece = _pieces select (_i - 1);
    _piece setPosWorld ((_last vectorAdd _next) vectorMultiply 0.5);
    _piece setVectorDirAndUp [_dir, vectorNormalized (_dir vectorCrossProduct ([[0, 0, 1], [1, 0, 0]] select (abs (_dir select 2) > 0.9)))];
    _piece setObjectScale _scale;
    _last = _next;
};
