#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * KeyDown handler of the tuner.
 *
 * Arguments:
 * 0: Display (not used) <DISPLAY>
 * 1: Key <NUMBER>
 * 2: Shift pressed <BOOL>
 * 3: Control pressed <BOOL>
 *
 * Return Value:
 * Key was used by the tuner <BOOL>
 *
 * Example:
 * [displayNull, 0x4D, false, false] call kat_visible_fnc_tunerKey
 *
 * Public: No
 */

params ["", "_key", "_shift", "_ctrl"];

// Patient deleted or respawned while tuning
if (isNull GVAR(tuneUnit)) exitWith {
    call FUNC(tunerStop);
    false
};

private _id = GVAR(propIds) select GVAR(tuneIndex);
private _fit = +([GVAR(tuneUnit), _id] call FUNC(getFit));
private _changed = true;

private _axis = switch (_key) do {
    case DIK_NUMPAD6: {[1, 0, 0]};
    case DIK_NUMPAD4: {[-1, 0, 0]};
    case DIK_NUMPAD8: {[0, 1, 0]};
    case DIK_NUMPAD2: {[0, -1, 0]};
    case DIK_NUMPAD9: {[0, 0, 1]};
    case DIK_NUMPAD3: {[0, 0, -1]};
    default {[]};
};

private _used = true;
switch (true) do {
    case (_axis isNotEqualTo [] && _shift): {
        private _angle = [5, 1] select _ctrl;
        _fit set [1, vectorNormalized ([_fit select 1, _axis, _angle] call FUNC(rotate))];
        _fit set [2, vectorNormalized ([_fit select 2, _axis, _angle] call FUNC(rotate))];
    };
    case (_axis isNotEqualTo []): {
        _fit set [0, (_fit select 0) vectorAdd (_axis vectorMultiply ([0.01, 0.002] select _ctrl))];
    };
    case (_key == DIK_ADD): {_fit set [3, (_fit select 3) + 0.05]};
    case (_key == DIK_SUBTRACT): {_fit set [3, ((_fit select 3) - 0.05) max 0.1]};
    case (_key == DIK_NUMPAD0): {
        GVAR(tuneIndex) = (GVAR(tuneIndex) + 1) % count GVAR(propIds);
        if ((GVAR(propIds) select GVAR(tuneIndex)) == "bandageBodyVest" && {vest GVAR(tuneUnit) == ""}) then {
            GVAR(tuneIndex) = (GVAR(tuneIndex) + 1) % count GVAR(propIds);
        };
        [GVAR(tuneUnit)] call FUNC(updateUnit);
        _changed = false;
    };
    case (_key == DIK_DIVIDE): {
        private _key = [GVAR(tuneUnit), _id] call FUNC(fitKey);
        private _own = GVAR(ownFits) get _key;
        if (!isNil "_own") then {
            _own deleteAt _id;
            if (count _own == 0) then {GVAR(ownFits) deleteAt _key};
        };
        _changed = false;
        call FUNC(refresh);
    };
    case (_key == DIK_NUMPAD5): {
        private _lines = [];
        {
            private _fits = _y;
            private _items = (keys _fits) apply {"        " + str [_x, _fits get _x]};
            if (_items isNotEqualTo []) then {
                _lines pushBack (format ["    [%1, [", str _x] + endl + (_items joinString ("," + endl)) + endl + "    ]]");
            };
        } forEach GVAR(ownFits);
        private _text = _lines joinString ("," + endl);
        {INFO(_x)} forEach (_text splitString endl);
        copyToClipboard _text;
        systemChat LLSTRING(Tuner_Exported);
        _changed = false;
    };
    case (_key == DIK_DECIMAL): {_changed = false; call FUNC(tunerStop)};
    default {_used = false};
};

if (_used && _changed) then {
    private _key = [GVAR(tuneUnit), _id] call FUNC(fitKey);
    (GVAR(ownFits) getOrDefault [_key, createHashMap, true]) set [_id, _fit];
    call FUNC(refresh);
};
if (_used && {!isNull GVAR(tuneUnit)}) then {
    call FUNC(tunerShow);
};

_used
