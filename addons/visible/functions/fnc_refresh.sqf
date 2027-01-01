#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Places all props again, after their settings or fits have changed
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call kat_visible_fnc_refresh
 *
 * Public: No
 */

{
    _y params ["_unit", "_props"];
    if (!isNull _unit) then {
        {[_unit, _x, _y select 0] call FUNC(place)} forEach _props;
        _y set [4, []];
        {if (!isNull attachedTo (_y select 0) && {_x select [0, 5] == "ivBag"}) then {detach (_y select 0)}} forEach _props;
    };
} forEach GVAR(patients);
