#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Finds the AEDs a unit is connected to, by the pads and by the vitals monitor on an arm.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Cached result of fnc_isLyingStill (optional) <BOOL>
 *
 * Return Value:
 * Devices as [provider, class, prop id on the ground or "", side, ids of the connected props] <ARRAY>
 * provider: placed AED, or the medic who has it in the inventory
 * side: "L" or "R" for the arm of the vitals monitor, "" without one
 *
 * Example:
 * [cursorObject] call kat_visible_fnc_getMonitors
 *
 * Public: No
 */

params ["_unit", "_lying"];

private _devices = [];
private _add = {
    params ["_provider", "_source", "_class", "_side", "_connected"];
    // Source 0: carried by a medic, 1: placed, 2: vehicle
    if (isNull _provider || {_source == 2} || {!(_class in GVAR(monitorModels))}) exitWith {};
    private _index = _devices findIf {(_x select 0) == _provider && {(_x select 1) == _class}};
    if (_index < 0) exitWith {
        private _propId = "";
        if (_source == 0) then {
            if (isNil "_lying") then {_lying = [_unit] call FUNC(isLyingStill)};
            if (_lying) then {_propId = format ["%1_%2", _class, count _devices]};
        };
        _devices pushBack [_provider, _class, _propId, _side, _connected];
    };
    private _device = _devices select _index;
    _device set [3, _side];
    (_device select 4) append _connected;
};

if (_unit getVariable [QEGVAR(circulation,DefibrillatorPads_Connected), false]) then {
    (_unit getVariable [QEGVAR(circulation,Defibrillator_Provider), []]) params [
        ["_provider", objNull, [objNull]], ["_source", 2, [0]], ["_class", "", [""]]
    ];
    [_provider, _source, _class, "", ["padRight", "padLeft"]] call _add;
};
if (_unit getVariable [QEGVAR(circulation,AED_X_VitalsMonitor_Connected), false]) then {
    (_unit getVariable [QEGVAR(circulation,AED_X_VitalsMonitor_Provider), []]) params [
        ["_provider", objNull, [objNull]], ["_source", 2, [0]], ["_part", 3, [0]]
    ];
    private _arm = ["Right", "Left"] select (_part == 2);
    [_provider, _source, "kat_X_AED", _arm select [0, 1], ["cuff" + _arm, "clip" + _arm]] call _add;
};

_devices
