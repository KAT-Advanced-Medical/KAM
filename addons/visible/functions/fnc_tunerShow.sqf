#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Shows the current prop's values and the tuner keys.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call kat_visible_fnc_tunerShow
 *
 * Public: No
 */

private _id = GVAR(propIds) select GVAR(tuneIndex);
([GVAR(tuneUnit), _id] call FUNC(getFit)) params ["_position", "_dir", "_up", "_scale"];
private _key = [GVAR(tuneUnit), _id] call FUNC(fitKey);
private _map = GVAR(ownFits) get _key;
private _own = !isNil "_map" && {_id in _map};

hintSilent format [
    LLSTRING(Tuner_Hint),
    _id, ["", " " + LLSTRING(Tuner_Changed)] select _own, _key, _position, _dir, _up, _scale
];
