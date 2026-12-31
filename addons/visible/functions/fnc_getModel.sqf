#include "..\script_component.hpp"
/*
 * Author: AndrejStreicher (DoubleCrossSVK)
 * Returns the model of a prop. The blood on a bandage follows the wounds below it. Its variant, with
 * other turns and splotches, depends only on the unit and the body part, so it is the same on every client and each
 * time the prop is created again.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Prop id <STRING>
 * 2: Step of blood on a bandage, see fnc_getBandageStep (default: 2) <NUMBER>
 *
 * Return Value:
 * Path <STRING>
 *
 * Example:
 * [cursorObject, "bandageHead", 2] call kat_visible_fnc_getModel
 *
 * Public: No
 */

params ["_unit", "_id", ["_step", 2]];

private _model = (GVAR(props) get _id) select 0;
if !("%1" in _model) exitWith {_model};

// Local units have no network id, and none had one in singleplayer before Arma 3 2.18
private _seed = netId _unit;
if (_seed in ["", "0:0"]) then {_seed = hashValue _unit};

// The same for both arms, both legs, and the body with and without a vest: the blood stays when a vest comes off
private _kind = switch (true) do {
    case ("Arm" in _id): {"arm"};
    case ("Leg" in _id): {"leg"};
    case ("Head" in _id): {"head"};
    default {"body"};
};
// Own hash, because it has to be equal on all computers. Stays below 2^24, where numbers are still exact
private _hash = 0;
{_hash = (_hash * 137 + _x) % 99991} forEach toArray (_seed + _kind);

private _count = GVAR(bandageVariants);
// 211 and 101 mix the hash, so that people next to each other, who have similar ids, mostly differ
private _variant = floor (_hash / 211) % _count;
// Never the same on both sides
if ("Right" in _id) then {_variant = (_variant + 1 + floor (_hash / 101) % (_count - 1)) % _count};
format [_model, _step, _variant + 1]
