#include "..\script_component.hpp"
/*
 * Author: Garth 'L-H' de Wet
 * Modified: Mazinski
 * Displays the JCAD on screen.
 *
 * Arguments:
 * 0: unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player] call kat_chemical_fnc_showChemDetector
 *
 * Public: Yes
 */

params ["_unit"];

private _detector = [_unit] call FUNC(getDetector);
if (_detector == "") exitWith {};

// A detector's display must inherit KAT_ChemicalDetector: its onLoad and control idcs are what this function uses
private _rscTitle = getText (configFile >> "CfgWeapons" >> _detector >> QUOTE(ADDON) >> "display");
if !(isClass (configFile >> "RscTitles" >> _rscTitle)) then {
    _rscTitle = "KAT_ChemicalDetector";
};

"KAT_ChemicalDetector" cutRsc [_rscTitle, "PLAIN", 0, true];

if (isNull (uiNamespace getVariable ["KAT_ChemicalDetector", displayNull])) exitWith {};

GVAR(ChemDetectorActive) = true;

private _display = uiNamespace getVariable ["KAT_ChemicalDetector", displayNull];
private _background = _display displayCtrl 18801;
private _time = _display displayCtrl 18804;
private _exposure = _display displayCtrl 18805;

[{
    _this params ["_args", "_pfhID"];
    _args params ["_unit", "_time", "_exposure", "_detector"];

    if !(GVAR(ChemDetectorActive)) exitWith {
        _pfhID call CBA_fnc_removePerFrameHandler;
    };

    if !(alive _unit) exitWith {
        call FUNC(hideChemDetector);
        _pfhID call CBA_fnc_removePerFrameHandler;
    };

    // Also closes when swapped for another detector, whose display may differ
    if (([_unit] call FUNC(getDetector)) != _detector) exitWith {
        call FUNC(hideChemDetector);
        _pfhID call CBA_fnc_removePerFrameHandler;
    };

    private _intensity = _unit getVariable [QGVAR(areaIntensity), 0];

    if ((_unit getVariable [QGVAR(detectorEnabled), false])) then {

        private _hour = floor dayTime;
        private _minute = floor ((dayTime - _hour) * 60);

        // The "time" control is repurposed for the detected agent name when a
        // gas-id is currently registered on the unit, otherwise it falls back
        // to the in-game clock (preserves the original look when in clean air).
        private _gasId = _unit getVariable [QGVAR(currentCloudGasId), ""];
        private _last  = _unit getVariable [QGVAR(lastCloudExposure), -1e9];
        private _memWindow = missionNamespace getVariable [QGVAR(cloudIdMemoryTime), 30];

        if (_gasId != "" && {CBA_missionTime - _last <= _memWindow}) then {
            private _gasData = GVAR(gasRegistry) getOrDefault [_gasId, createHashMap];
            _time ctrlSetText (toUpper (_gasData getOrDefault ["displayName", _gasId]));
        } else {
            _time ctrlSetText (format ["%1:%2", [_hour, 2] call CBA_fnc_formatNumber, [_minute, 2] call CBA_fnc_formatNumber]);
        };

        _exposure ctrlSetText (_intensity toFixed 2);

        _unit setVariable [QGVAR(areaIntensity), _intensity, true];
    } else {
        _time ctrlSetText (LLSTRING(ChemicalDetector_Off));
        _exposure ctrlSetText ("-.--");
    };

}, 1, [
    _unit,
    _time,
    _exposure,
    _detector
]] call CBA_fnc_addPerFrameHandler;
