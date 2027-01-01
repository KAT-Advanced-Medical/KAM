#include "..\script_component.hpp"
/*
 * Author: Mazinski
 * Updates the respiratory variables
 *
 * Arguments:
 * 0: The Unit <OBJECT>
 * 1: Heart Rate <NUMBER>
 * 2: Anerobic Pressure <NUMBER>
 * 3: Blood Gas Array <ARRAY>
 * 4: Temperature <NUMBER>
 * 5: Barometric Pressure <NUMBER>
 * 6: Opioid Depression <NUMBER>
 * 7: ACE Fatigue <NUMBER>
 * 8: Time since last update <NUMBER>
 * 9: Sync value? <BOOL>
 *
 * ReturnValue:
 * Current O2 Saturation <NUMBER>
 *
 * Example:
 * [player, 80, 0.8, [40,90,0.96,24,7.4], 37, 760, 0, 0.1, 1, true] call kat_vitals_fnc_handleOxygenFunction;
 *
 * Public: No
 */

params ["_unit", "_actualHeartRate", "_anerobicPressure", "_bloodGas", "_temperature", "_baroPressure", "_opioidDepression", "_aceAnFatigue", "_deltaT", "_syncValues"];

#define MAXIMUM_RR 40
#define HEART_RATE_CO2_MULTIPLIER 60
#define MINIMUM_VENTILATION 2000
#define PACO2_MAX_CHANGE 0.05
#define PAO2_MAX_CHANGE 0.1
#define DEFAULT_FIO2 0.21
#define MINIMUM_DEPTH 0.2
#define CPR_VENTILATION_BOOST 200

// Diffuse non-penetrating alveolar damage (chemical pneumonitis, smoke inhalation, blast
// lung). 0 on any unit nothing has injured, which makes every term using it inert.
private _lungInjury = GET_LUNG_INJURY(_unit);

private _respiratoryRate = 0;
private _respiratoryDepression = 0;
private _respiratoryDepth = 0;
private _demandVentilation = 0;
private _actualVentilation = 0;
private _previousCyclePaco2 = (_bloodGas select 0);
// PaO2 is calculated from its previous value, so a nil or NaN would otherwise persist forever
private _previousCyclePao2 = _bloodGas param [1, DEFAULT_PAO2, [0]];
if (!finite _previousCyclePao2) then { _previousCyclePao2 = DEFAULT_PAO2; };

// A misplaced King LT, or one that still has to be confirmed, makes ventilating with a BVM ineffective
private _airwayPlacement = GET_AIRWAY_PLACEMENT(_unit);
private _airwayMisplaced = _airwayPlacement == AIRWAY_PLACEMENT_INCORRECT;
private _airwayUnconfirmed = EGVAR(airway,requireConfirmation)
    && {_unit getVariable [QEGVAR(airway,airway_item), ""] isEqualTo "Larynxtubus"}
    && {!(_unit getVariable [QEGVAR(airway,placementConfirmed), false])};
private _airwayLeaking = _airwayPlacement == AIRWAY_PLACEMENT_LEAK;
private _airwaySeal = [1, (1 - EGVAR(airway,leak_volumeLoss) / 100) max 0.01] select _airwayLeaking;
private _bvmInUse = !_airwayMisplaced && {!_airwayUnconfirmed} && {_unit getVariable [QEGVAR(breathing,BVMInUse), false]};

private _cprActive = alive (_unit getVariable [QACEGVAR(medical,CPR_provider), objNull]);
// When the setting is enabled, CPR without a BVM lets SpO2 recover through chest compressions alone
private _cprAssistSpO2 = _cprActive && {EGVAR(breathing,SpO2_CPR_Rise)} && {!_bvmInUse};

switch (true) do {
    case ((IN_CRDC_ARRST(_unit)) && _cprAssistSpO2): {
        // Dedicated CPR controller: rate and depth are held at zero so chest compressions do not produce
        // a respiratory rate, which would falsely read as return of spontaneous breathing (ROSC). Actual
        // ventilation is pushed above demand so oxygenation recovers without RR swinging on PaCO2. The boost
        // is scaled by a setting so the recovery speed can be tuned.
        _demandVentilation = MINIMUM_VENTILATION;
        _respiratoryDepression = 1;
        _respiratoryRate = 0;
        _respiratoryDepth = 0;
        _actualVentilation = MINIMUM_VENTILATION + (CPR_VENTILATION_BOOST * EGVAR(breathing,SpO2_CPR_RiseMultiplier));
    };
    case (IN_CRDC_ARRST(_unit)): {
        // When in arrest, there should be no effecive breaths but still a minimum O2 demand. Zero O2 demand would mean a dead patient. Actual ventilation is 1 to prevent issues in the gas tension functions
        _demandVentilation = MINIMUM_VENTILATION;
        _respiratoryDepression = 1;
        _respiratoryRate = [0, 20] select _bvmInUse;
        _respiratoryDepth = [0, 10] select _bvmInUse;
        _actualVentilation = 1;
    };
    default {
        // Ventilatory Demand comes from Heart Rate with increase demand from PaCO2 levels
        _demandVentilation = ((((_actualHeartRate * HEART_RATE_CO2_MULTIPLIER) / _anerobicPressure) + ((_previousCyclePaco2 - DEFAULT_PACO2) * 200)) max MINIMUM_VENTILATION);

        // Tidal Volume is modified by respiratory depth which can be supressed by opioids and pneumothroax
        _respiratoryDepth = [((DEFAULT_RESPIRATORY_DEPTH) - (_opioidDepression / 1.5)), 10] select _bvmInUse;
        private _tidalVolume = GET_KAT_SURFACE_AREA(_unit) * (_respiratoryDepth / 10) * _airwaySeal;

        // Respiratory Rate Calculation
        _respiratoryRate = [((_demandVentilation / _tidalVolume)) min MAXIMUM_RR, 20] select _bvmInUse;

        // If respiratory rate is low due to PaCO2, it starts increasing faster to compensate
        if (_previousCyclePaco2 > 50) then { _respiratoryRate = (_respiratoryRate + ((_previousCyclePaco2 - 50) * 0.2)) min MAXIMUM_RR};

        _actualVentilation = _tidalVolume * _respiratoryRate;
    };
};

private _paco2 = 40;

if (EGVAR(breathing,paco2Active)) then {
    // The greater the imbalance between CO2 explusion and O2 intake, the higher PaCO2 gets
    _paco2 = if ((_demandVentilation / _actualVentilation) == 1) then { _previousCyclePaco2 + (PACO2_MAX_CHANGE min (-PACO2_MAX_CHANGE max ((DEFAULT_PACO2 + ((_anerobicPressure max 1) - 1) * 150) - _previousCyclePaco2))) } else { [ _previousCyclePaco2 - (PACO2_MAX_CHANGE * _deltaT), _previousCyclePaco2 + (PACO2_MAX_CHANGE * _deltaT)] select ((_demandVentilation / _actualVentilation) > 1) };
};

private _etco2 = 37;

if (IN_CRDC_ARRST(_unit)) then {
    if (alive (_unit getVariable [QACEGVAR(medical,CPR_provider), objNull])) then {
        // If CPR is being provided, EtCO2 acts as a surrogate for remaining time patient can be in cardiac arrest before death
        _etco2 = (15 + (_paco2 / 40) - (((_unit getVariable [QACEGVAR(medical_statemachine,cardiacArrestTimeLeft), 1]) max 1) / (ACEGVAR(medical_statemachine,cardiacArrestTime)) * 10)) max 1;
    } else {
        // With no CPR, there is no movement in the chest, and so there is no EtCO2
        _etco2 = 0;
    };
} else {
    // Generated ETCO2 quadratic. Ensures ETCO2 moves with Respiratory Rate and is constantly below PaCO2
    // The quadratic peaks at RR ~37, so it rises with respiratory rate. Lung injury subtracts a
    // dead-space term that cancels that rise, holding EtCO2 flat while RR climbs and SpO2 falls -
    // the alveolar dead space of a shunt. Inert at zero injury.
    _etco2 = ((((-0.0416667 * (_respiratoryRate^2)) + (3.09167 * (_respiratoryRate))) * (_respiratoryDepth / 10 )) - ((LUNG_ETCO2_DEADSPACE_MAX) * _lungInjury)) max 5;
};

// Capnography reveals a misplaced tube, and reads low when air escapes past the seal
_etco2 = [_etco2 * _airwaySeal, 0] select _airwayMisplaced;

private _externalPh = 0;
private _pH = 7.4;

if (EGVAR(pharma,kidneyAction)) then {
    // Extenal pH impacts from saline is included
    _externalPh = _unit getVariable [QEGVAR(pharma,externalPh), 0];

    // Adjust dissociation constant based on temperature
    private _phConstant = ((-0.00006653 * (_temperature ^ 2)) - (0.03268 * _temperature) + 7.4);

    // pH is from the Henderson-Hasselbalch equation
    _pH = (_phConstant + log(24 / ((0.03 * _paco2)))) - ((_externalPh max 1) / 2000) - ((_aceAnFatigue / 2) / 3);
};

// Fractional Oxygen when breathing normal air is 0.21, 1 when breathing 100% Oxygen, and 0 when no air is being brought into the lungs
private _fio2 = switch (true) do {
    case (_airwayMisplaced): { 0 };
    case ((_unit getVariable [QEGVAR(airway,occluded), false]) || (_unit getVariable [QEGVAR(airway,obstruction), false])): {
        [0, DEFAULT_FIO2] select ((_unit getVariable [QEGVAR(airway,recovery), false]) || (_unit getVariable [QEGVAR(airway,overstretch), false]))
    };
    case ((_respiratoryRate == 0) && (EGVAR(breathing,SpO2_perfusion)) && !_cprAssistSpO2): { 0 };
    // Genuine total ventilation failure - air cannot reach the alveoli at all. Unchanged.
    case ((_unit getVariable [QEGVAR(breathing,tensionpneumothorax), false]) || (_unit getVariable [QEGVAR(breathing,hemopneumothorax), false])): { 0 };
    // Legacy binary airPoisoning kill, kept for missions and mods that set the flag directly.
    // Suppressed once the graded lung-injury model is driving, otherwise it would override it.
    case ((_lungInjury <= 0) && {_unit getVariable [QEGVAR(chemical,airPoisoning), false]}): { 0 };
    case (_unit getVariable [QEGVAR(breathing,oxygenMaskActive), false]): { 0.95 };
    case (!_airwayUnconfirmed && {_unit getVariable [QEGVAR(breathing,oxygenTankConnected), false]}): { 1 };
    default { DEFAULT_FIO2 };
};

// Alveolar Gas equation. PALVO2 is largely impacted by Barometric Pressure and FiO2
private _pALVo2 = ((_fio2 * (_baroPressure - 47)) - (_paco2 / _anerobicPressure)) max 1;

// Lung injury degrades alveolar-to-arterial oxygen transfer through two mechanisms that
// respond to supplemental oxygen differently:
//   shunt     - multiplicative, so raising FiO2 overcomes it proportionally (V/Q mismatch,
//               recruitable alveoli)
//   diffusion - a fixed mmHg penalty that high FiO2 cannot overcome (alveolar oedema)
// Together they give a smooth SpO2 decline that oxygen therapy can bridge but not cure.
if (_lungInjury > 0) then {
    _pALVo2 = ((_pALVo2 * (1 - ((LUNG_SHUNT_MAX) * _lungInjury))) - ((LUNG_DIFFUSION_MAX) * _lungInjury)) max 1;
};

// PaO2 comes from ventilation shortage multipled by RBC volume
private _pao2 = (DEFAULT_PAO2 - ((DEFAULT_ECB / ((GET_BODY_FLUID(_unit) select 0) max 500)) * ((_demandVentilation - _actualVentilation) / 120)));

// PaO2 is shifted by the difference between PALVO2 and PaO2, capped by PALVO2
_pao2 = (((linearConversion[-50, 50, (_pALVo2 - _pao2), -20, 20, false]) + _pao2) min _pALVo2) max 0;

// Air escaping past a leaking King LT limits the SpO2 that can be reached, this is the inverse of the dissociation curve below
if (_airwayLeaking && {EGVAR(airway,leak_lowestSpO2) < 100}) then {
    private _leakSaturation = EGVAR(airway,leak_lowestSpO2) / 100;
    _pao2 = _pao2 min ((25 - (((_pH / DEFAULT_PH) - 1) * 150)) * ((_leakSaturation / (1 - _leakSaturation)) ^ (1 / 2.7)));
};

private _airwayDesatMultiplier = switch (_airwayPlacement) do {
    case AIRWAY_PLACEMENT_INCORRECT: {EGVAR(airway,incorrectPlacement_desaturationRate)};
    case AIRWAY_PLACEMENT_LEAK: {EGVAR(airway,leak_desaturationRate)};
    default {1};
};

private _arrestPerfusion = [1, (1 * EGVAR(breathing,SpO2_PerfusionMultiplier))] select ((IN_CRDC_ARRST(_unit)) && (EGVAR(breathing,SpO2_perfusion)));
// Scale positive PaO2 shift rate when BVM with supplemental O2 is in use
private _bvmPositiveMultiplier = [1, EGVAR(breathing,BVMOxygen_Multiplier)] select (_bvmInUse && {_unit getVariable [QEGVAR(breathing,oxygenTankConnected), false]});
// PaO2 moves in controlled steps to prevent hard movements when Ventilation Demand spikes
// Flooded alveoli desaturate faster than the model's baseline slew allows. Without this, severe
// lung injury resolves before PaO2 can travel far enough to express it. Evaluates to exactly 1
// at zero injury, so no other cause of hypoxia is affected.
private _lungDesatMultiplier = 1 + (_lungInjury * EGVAR(breathing,lungInjury_desatRate));

_pao2 = if (_previousCyclePao2 != _pao2) then { ([ (_previousCyclePao2 - ((PAO2_MAX_CHANGE * EGVAR(breathing,SpO2_MultiplyNegative) * _arrestPerfusion * _lungDesatMultiplier * _airwayDesatMultiplier) * _deltaT)) , (_previousCyclePao2 + ((PAO2_MAX_CHANGE * EGVAR(breathing,SpO2_MultiplyPositive) * _bvmPositiveMultiplier) * _deltaT))] select ((_previousCyclePao2 - _pao2) < 0)) } else { _pao2 };

// Oxy-Hemo Dissociation Curve, driven by PaO2 with shaping done by pH.
private _o2Sat = (((_pao2 max 1)^2.7 / ((25 - (((_pH / DEFAULT_PH) - 1) * 150))^2.7 + _pao2^2.7))) min 0.999;

_unit setVariable [VAR_BREATHING_RATE, (_respiratoryRate max 0), _syncValues];
_unit setVariable [VAR_BLOOD_GAS, [_paco2, _pao2, _o2Sat, 24, _pH, _etco2], _syncValues];
_unit setVariable [QGVAR(respiratoryDepth), ((_respiratoryDepth) max 0), _syncValues];
_o2Sat * 100
