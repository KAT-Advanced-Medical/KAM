#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Chooses which running IV bags of a unit are shown and where they hang.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: kat_pharma_IV of the unit <ARRAY>
 * 2: Cached result of fnc_isLyingStill (optional) <BOOL>
 *
 * Return Value:
 * 0: On poles, otherwise clipped to the chest <BOOL>
 * 1: Bags as [slot, fluid, size in ml, quarters left, id of the IV prop], slots are L1, L2, R1, R2 <ARRAY>
 *
 * Example:
 * [cursorObject, [0, 0, 1, 0, 0, 0]] call kat_visible_fnc_getDrips
 *
 * Public: No
 */

params ["_unit", "_lines", "_lying"];

// [volume left, type, body part, treatment, ...]
private _raw = _unit getVariable QACEGVAR(medical,ivBags);
if (isNil "_raw" || {_raw isEqualTo []}) exitWith {[false, []]};
private _bags = _raw select {
    (_x param [2, 0]) > 0 && {(_lines select (_x select 2)) > 0}
};
if (_bags isEqualTo []) exitWith {[false, []]};

private _pole = if (isNil "_lying") then {[_unit] call FUNC(isLyingStill)} else {_lying};

// One bag of every limb first, then the sternal IO, then further bags
private _seen = [];
private _order = _bags apply {
    private _part = _x select 2;
    [if (_part in _seen) then {2} else {_seen pushBack _part; parseNumber (_part == 1)}, _x]
};
private _sorted = [];
{
    private _rank = _x;
    _sorted append ((_order select {_x select 0 == _rank}) apply {_x select 1});
} forEach [0, 1, 2];


private _capacity = [1, 2] select _pole;
private _left = 0;
private _right = 0;
private _drips = [];
private _sternalLeft = -1; // side of the first sternal bag, the next one joins it
{
    _x params ["_volume", ["_type", ""], "_part", ["_treatment", ""]];
    private _onLeft = _part in [2, 4];
    if (_part == 1) then {
        if (_sternalLeft < 0) then {_sternalLeft = parseNumber (_left <= _right)};
        _onLeft = _sternalLeft == 1;
        // That side is full
        if (([_right, _left] select _onLeft) >= _capacity) then {_onLeft = !_onLeft};
    };
    if (([_right, _left] select _onLeft) < _capacity) then {
        private _slot = if (_onLeft) then {_left = _left + 1; format ["L%1", _left]} else {_right = _right + 1; format ["R%1", _right]};
        private _size = GVAR(ivVolumes) get _treatment;
        if (isNil "_size") then {
            private _config = configFile >> "ace_medical_treatment" >> "IV";
            _size = getNumber (_config >> _treatment >> "volume");
            if (_size <= 0) then {_size = getNumber (_config >> "volume") max 250};
            GVAR(ivVolumes) set [_treatment, _size];
        };
        private _fluid = toLowerANSI _type;
        _drips pushBack [
            _slot,
            ["saline", _fluid] select (_fluid in ["blood", "plasma"]),
            // The closest of the modelled sizes
            [[1000, 500] select (_size < 750), 250] select (_size < 375),
            (ceil (4 * _volume / _size)) max 1 min 4,
            ["ioSternal", "ivLeftArm", "ivRightArm", "ivLeftLeg", "ivRightLeg"] select (_part - 1)
        ];
    };
} forEach _sorted;

[_pole, _drips]
