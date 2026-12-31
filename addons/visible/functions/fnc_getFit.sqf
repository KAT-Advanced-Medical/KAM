#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Returns where a prop sits on a unit, before the sliders in the settings.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Prop id <STRING>
 *
 * Return Value:
 * [position, dir, up, scale] <ARRAY>
 *
 * Example:
 * [cursorObject, "padLeft"] call kat_visible_fnc_getFit
 *
 * Public: No
 */

params ["_unit", "_id"];

// The player's own changes, then those that come with the mod
if (count GVAR(ownFits) > 0 || {count GVAR(fits) > 0}) then {
    private _key = [_unit, _id] call FUNC(fitKey);
    private _fit = [];
    private _map = GVAR(ownFits) get _key;
    if (!isNil "_map") then {_fit = _map getOrDefault [_id, []]};
    if (_fit isEqualTo []) then {
        _map = GVAR(fits) get _key;
        if (!isNil "_map") then {_fit = _map getOrDefault [_id, []]};
    };
    if (_fit isNotEqualTo []) exitWith {_fit};
    _this call FUNC(defaultFit)
} else {
    _this call FUNC(defaultFit)
};
