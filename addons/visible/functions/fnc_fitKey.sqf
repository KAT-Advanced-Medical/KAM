#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Returns what decides how a prop has to sit on a unit: its uniform, vest or headgear, or nothing for
 * props on the face and fingers. Variants with the same model, e.g. in other colours, share one key.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Prop id <STRING>
 *
 * Return Value:
 * Key in GVAR(fits) <STRING>
 *
 * Example:
 * [cursorObject, "padLeft"] call kat_visible_fnc_fitKey
 *
 * Public: No
 */

params ["_unit", "_id"];

if (_id in GVAR(sameIds)) exitWith {"everybody"};

private _class = uniform _unit;
private _kind = "uniform:";
if (_id == "bandageHead") then {
    _class = headgear _unit;
    _kind = "headgear:";
};
if ((_id in GVAR(chestIds) && {vest _unit != ""}) || {_id == "bandageBodyVest"}) then {
    _class = vest _unit;
    _kind = "vest:";
};

private _key = GVAR(fitKeys) get (_kind + _class);
if (isNil "_key") then {
    private _info = configFile >> "CfgWeapons" >> _class >> "ItemInfo";
    private _model = if (_kind == "uniform:") then {
        getText (configFile >> "CfgVehicles" >> getText (_info >> "uniformClass") >> "model")
    } else {
        getText (_info >> "uniformModel")
    };
    _key = _kind + toLowerANSI ([_model, _class] select (_model == ""));
    GVAR(fitKeys) set [_kind + _class, _key];
};
_key
