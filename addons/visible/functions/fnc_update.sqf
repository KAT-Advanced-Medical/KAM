#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Finds the units close to the camera twice a second. fnc_follow then checks them, a few on every
 * frame, so that no single frame has to do all the work.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call kat_visible_fnc_update
 *
 * Public: No
 */

private _near = [];
if (GVAR(enabled)) then {
    private _range = GVAR(distance);
    _near = (allUnits + allDeadMen) inAreaArray [positionCameraToWorld [0, 0, 0], _range, _range, 0, false, _range];
};

if (count GVAR(patients) > 0) then {
    private _nearKeys = createHashMapFromArray (_near apply {[hashValue _x, true]});
    {
        if !(_x in _nearKeys) then {[_x] call FUNC(remove)}; // also deleted units
    } forEach (keys GVAR(patients));
};

// If the previous pass could not finish (FPS dip), rotate start so tail units do not starve
private _count = count _near;
if (_count > 1 && {GVAR(queue) isNotEqualTo []}) then {
    private _offset = (GVAR(queueOffset) + ((_count - count GVAR(queue)) max 1)) % _count;
    GVAR(queueOffset) = _offset;
    _near = (_near select [_offset, _count - _offset]) + (_near select [0, _offset]);
} else {
    GVAR(queueOffset) = 0;
};

GVAR(queue) = _near;
private _fps = diag_fps min (diag_fpsMin max 10);
GVAR(batch) = ceil (_count / ((_fps * 0.4) max 1)); // done before the next call
