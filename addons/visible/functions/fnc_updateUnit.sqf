#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Matches the props of a unit with its medical state. Everything is local to this client.
 *
 * Patients are stored in GVAR(patients) as
 * 0: Unit <OBJECT>
 * 1: Props, id -> [object, last spot of an AED] <HASHMAP>
 * 2: Hoses, IV lines and cables, id -> [pieces, number in use, last shape] <HASHMAP>
 * 3: What the props were made for, result of fnc_getWanted and the clothes <ARRAY>
 * 4: Joints when the props were last placed, [] to place them again <ARRAY>
 * 5: Time of the last check by fnc_follow <NUMBER>
 * 6: Has props that fnc_follow needs to place <BOOL>
 * 7: Was within detail range on the last check <BOOL>
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call kat_visible_fnc_updateUnit
 *
 * Public: No
 */

params ["_unit"];
if (isNull _unit) exitWith {};

private _key = hashValue _unit;
private _patient = GVAR(patients) getOrDefault [_key, []];

// Small and thin things only up close. A bit further when already shown, so that they do not flicker
private _known = _patient isNotEqualTo [];
private _hadDetail = _patient param [7, false];
private _detailRange = GVAR(distance) * ([0.5, 0.55] select _hadDetail);
private _camera = positionCameraToWorld [0, 0, 0];
private _detail = (_unit distanceSqr _camera) < (_detailRange * _detailRange);
private _wanted = [_unit, _detail, _camera] call FUNC(getWanted);
_wanted params ["_ids", "_hoseIds", "_drips", "_devices", "_bandageSteps"];

if (_ids isEqualTo []) exitWith {
    if (_known) then {[_key] call FUNC(remove)};
};
if (!_known) then {
    _patient = [_unit, createHashMap, createHashMap, [], [], 0, false, _detail];
    GVAR(patients) set [_key, _patient];
} else {
    _patient set [7, _detail];
};

private _clothes = [uniform _unit, vest _unit, headgear _unit];
_wanted pushBack _clothes;
_patient params ["", "_props", "_hoses", "_before"];
if (_wanted isEqualTo _before && {(values _props) findIf {isNull (_x select 0)} < 0}) exitWith {};

// Bandages with another amount of blood than before are made again. Those without wounds, in the tuner, are medium
private _stepOf = createHashMapFromArray _bandageSteps;
private _stepBefore = createHashMapFromArray (_before param [4, []]);
{
    if (!(_x in _ids) || {(_stepOf getOrDefault [_x, 2]) != (_stepBefore getOrDefault [_x, 2])}) then {
        deleteVehicle ((_props get _x) select 0);
        _props deleteAt _x;
    };
} forEach (keys _props);
{
    if !(_x in _hoseIds) then {
        {deleteVehicle _x} forEach ((_hoses get _x) select 0);
        _hoses deleteAt _x;
    };
} forEach (keys _hoses);

private _changed = (_before param [5, _clothes]) isNotEqualTo _clothes;
if (_changed) then {
    {if (_x select [0, 5] == "ivBag" && {!isNull attachedTo (_y select 0)}) then {detach (_y select 0)}} forEach _props;
};
{
    private _prop = (_props getOrDefault [_x, [objNull]]) select 0;
    private _new = isNull _prop;
    if (_new) then {
        _prop = createSimpleObject [[_unit, _x, _stepOf getOrDefault [_x, 2]] call FUNC(getModel), [0, 0, 0], true];
        _props set [_x, [_prop, []]];
    };
    if (_new || _changed) then {[_unit, _x, _prop] call FUNC(place)};
} forEach _ids;
{
    if !(_x in _hoses) then {_hoses set [_x, [[], 0, []]]}; // fnc_placeHose creates the pieces
} forEach _hoseIds;

_drips params [["_onPole", false], ["_dripList", []]];
if (!_onPole && {_dripList isNotEqualTo []} && {_hoseIds isEqualTo []}) then {
    // Chest-clipped IV bags without visible lines only need attaching once (and on clothes change)
    [_unit, _props, _hoses, _drips] call FUNC(placeDrips);
};

_patient set [3, _wanted];
_patient set [4, []];
_patient set [6, _hoseIds isNotEqualTo []
    || {_onPole && {_dripList isNotEqualTo []}}
    || {_devices findIf {(_x select 2) != ""} > -1}
    || {"tank150" in _props} || {"tank300" in _props}
    || {GVAR(jointPropIds) findIf {_x in _props} > -1}];
