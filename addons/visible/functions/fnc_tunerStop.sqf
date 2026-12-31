#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Ends placement tuning and saves the changes
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call kat_visible_fnc_tunerStop
 *
 * Public: No
 */

private _oldUnit = GVAR(tuneUnit);
if (GVAR(tuneEH) >= 0) then {
    (findDisplay 46) displayRemoveEventHandler ["KeyDown", GVAR(tuneEH)];
    private _saved = [];
    {
        if (count _y > 0) then {
            _saved pushBack [_x, (keys _y) apply {[_x, _y get _x]}];
        };
    } forEach GVAR(ownFits);
    profileNamespace setVariable [QGVAR(fits), _saved];
    saveProfileNamespace;
};
GVAR(tuneEH) = -1;
GVAR(tuneUnit) = objNull;
if (!isNull _oldUnit) then {[_oldUnit] call FUNC(updateUnit)};
hintSilent "";
