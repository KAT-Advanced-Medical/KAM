#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Returns what a unit should currently show, read from KAT's and ACE's public patient variables.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Close enough for hoses, cables and things on fingers <BOOL>
 * 2: Camera AGL position (optional) <ARRAY>
 *
 * Return Value:
 * 0: Ids of the props <ARRAY>
 * 1: Ids of the hoses, IV lines and cables <ARRAY>
 * 2: Result of fnc_getDrips <ARRAY>
 * 3: Result of fnc_getMonitors <ARRAY>
 * 4: Blood on the bandages, [[id, step of fnc_getBandageStep], ...] <ARRAY>
 *
 * Example:
 * [cursorObject, true] call kat_visible_fnc_getWanted
 *
 * Public: No
 */

params ["_unit", "_detail", "_camera"];

// attachTo does not work on units inside vehicles
if (!isNull objectParent _unit || {isObjectHidden _unit}) exitWith {[[], [], [], [], []]};

private _wanted = [];
private _hoses = [];

// Head props would fill the view when looking through the patient's own eyes (keep visible in external / Zeus / script cameras)
private _showHead = _unit != ACE_player || {cameraView == "EXTERNAL"} || {
    if (isNil "_camera") then {_camera = positionCameraToWorld [0, 0, 0]};
    (eyePos _unit) distanceSqr (AGLToASL _camera) > 0.25
};
if (_showHead) then {
    switch (_unit getVariable [QEGVAR(airway,airway_item), ""]) do {
        case "Larynxtubus": {_wanted pushBack "kingLT"};
        case "Guedeltubus": {_wanted pushBack "guedel"};
    };
    // Only while a medic is ventilating. The type comes from fnc_bvmStarted; without it, it is the plain BVM
    if (_unit getVariable [QEGVAR(breathing,BVMInUse), false]) then {
        private _type = (_unit getVariable [QGVAR(bvm), [""]]) select 0;
        private _bvm = ["bvmMask", "bvmTube"] select ("kingLT" in _wanted);
        switch (_type) do {
            case "pocket": {_wanted pushBack (_bvm + "Pocket")};
            case "tank150";
            case "tank300": {
                _wanted append [_bvm + "Oxygen", _type];
                _hoses pushBack "hose";
            };
            default {_wanted pushBack _bvm};
        };
    };
};

// KAT clears only the flag in some cases, so check both like its own GUI does
if (_detail && {_unit getVariable [QEGVAR(breathing,pulseoximeter), false]}) then {
    (_unit getVariable [QEGVAR(breathing,PulseOximeter_Attached), [0, 0]]) params ["_left", "_right"];
    if (_left > 0) then {_wanted pushBack "pulseOxLeft"};
    if (_right > 0) then {_wanted pushBack "pulseOxRight"};
};

private _padsConnected = _unit getVariable [QEGVAR(circulation,DefibrillatorPads_Connected), false];
if (_padsConnected) then {
    _wanted append ["padRight", "padLeft"];
};

// Vitals monitor: cuff and finger clip on one arm, unless KAT's pulse oximeter is on that hand
private _monitorConnected = _unit getVariable [QEGVAR(circulation,AED_X_VitalsMonitor_Connected), false];
if (_monitorConnected) then {
    private _part = (_unit getVariable [QEGVAR(circulation,AED_X_VitalsMonitor_Provider), []]) param [2, 3];
    private _arm = ["Right", "Left"] select (_part == 2);
    _wanted pushBack ("cuff" + _arm);
    if (_detail && {!(("pulseOx" + _arm) in _wanted)}) then {_wanted pushBack ("clip" + _arm)};
};

// AEDs and cables, placed by fnc_placeMonitors
private _devices = if (_padsConnected || _monitorConnected) then {[_unit] call FUNC(getMonitors)} else {[]};
{
    _x params ["", "", "_propId", "", "_connected"];
    if (_propId != "") then {_wanted pushBack _propId};
    {
        if (_x in _wanted) then {_hoses pushBack ("cable_" + _x)};
    } forEach _connected;
} forEach _devices;

if (_unit getVariable [QEGVAR(breathing,activeChestSeal), false]) then {_wanted pushBack "chestSeal"};

// Per body part: head, body, left arm, right arm, left leg, right leg
private _tourniquets = _unit getVariable VAR_TOURNIQUET;
if (!isNil "_tourniquets") then {
    {
        if (_tourniquets select (_forEachIndex + 2) > 0) then {_wanted pushBack ("tourniquet" + _x)};
    } forEach ["LeftArm", "RightArm", "LeftLeg", "RightLeg"];
};

private _shown = [false, []];
private _lines = _unit getVariable QEGVAR(pharma,IV);
if (!isNil "_lines") then {
    private _hasIV = false;
    if (_lines select 1 > 0) then {
        _wanted pushBack "ioSternal";
        _hasIV = true;
    };
    {
        if (_lines select (_forEachIndex + 2) > 0) then {
            _wanted pushBack ("iv" + _x);
            _hasIV = true;
        };
    } forEach ["LeftArm", "RightArm", "LeftLeg", "RightLeg"];

    // Running IV bags, placed by fnc_placeDrips
    if (_hasIV) then {
        _shown = [_unit, _lines] call FUNC(getDrips);
        _shown params ["_onPole", "_drips"];
        {
            _x params ["_slot", "_fluid", "_size", "_level"];
            _wanted pushBack format ["ivBag%1_%2_%3_%4", _slot, _fluid, _size, _level];
            _hoses pushBack format ["line%1_%2", _slot, _fluid];
            if (_onPole) then {_wanted pushBackUnique ("ivPole" + (_slot select [0, 1]))};
        } forEach _drips;
    };
};

// One per body part, once nothing on it is left to bandage and until the wounds are stitched
private _bandageSteps = [];
if (GVAR(bandages)) then {
    private _bandaged = _unit getVariable VAR_BANDAGED_WOUNDS;
    if (!isNil "_bandaged" && {count _bandaged > 0}) then {
        private _open = _unit getVariable VAR_OPEN_WOUNDS;
        private _hasOpen = !isNil "_open" && {count _open > 0};
        private _parts = if (_showHead) then {
            ["Body", "LeftArm", "RightArm", "LeftLeg", "RightLeg", "Head"]
        } else {
            ["Body", "LeftArm", "RightArm", "LeftLeg", "RightLeg"]
        };
        {
            private _part = toLowerANSI _x;
            private _bList = _bandaged get _part;
            if (
                !isNil "_bList"
                && {_bList findIf {_x select 1 > 0.01} > -1}
                // [class, amount, bleeding, damage]. Bruises do not bleed and cannot be bandaged
                && {!_hasOpen || {(_open getOrDefault [_part, []]) findIf {_x select 1 > 0.01 && {_x select 2 > 0}} == -1}}
            ) then {
                private _id = "bandage" + _x + (["", "Vest"] select (_x == "Body" && {vest _unit != ""}));
                _wanted pushBack _id;
                _bandageSteps pushBack [_id, [_bList] call FUNC(getBandageStep)];
            };
        } forEach _parts;
    };
};

if (_unit == GVAR(tuneUnit)) then {
    _wanted pushBackUnique (GVAR(propIds) select GVAR(tuneIndex));
};

[_wanted, [[], _hoses] select _detail, _shown, _devices, _bandageSteps]
