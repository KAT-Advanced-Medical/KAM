
// Enable airway injuries
[
    QGVAR(enable),
    "CHECKBOX",
    LLSTRING(SETTING_ENABLE),
    [CBA_SETTINGS_CAT, ELSTRING(GUI,SubCategory_Basic)],
    [true],
    true
] call CBA_fnc_addSetting;

// Settable action time for CheckAirway
[
    QGVAR(CheckAirway_time),
    "SLIDER",
    [LLSTRING(TIME_CHECKAIRWAY),LLSTRING(TIME_CHECKAIRWAY_DESC)],
    [CBA_SETTINGS_CAT, ELSTRING(GUI,SubCategory_Basic)],
    [1, 10, 2, 0],
    true
] call CBA_fnc_addSetting;

// airway Injuries probability obstruction
[
    QGVAR(probability_obstruction),
    "SLIDER",
    [LLSTRING(SETTING_obstruction),LLSTRING(SETTING_obstruction_DESC)],
    [CBA_SETTINGS_CAT, ELSTRING(GUI,SubCategory_Basic)],
    [0, 100, 15, 0],
    true
] call CBA_fnc_addSetting;

// airway Injuries probability occluded
[
    QGVAR(probability_occluded),
    "SLIDER",
    [LLSTRING(SETTING_occluded),LLSTRING(SETTING_occluded_DESC)],
    [CBA_SETTINGS_CAT, ELSTRING(GUI,SubCategory_Basic)],
    [0, 100, 10, 0],
    true
] call CBA_fnc_addSetting;

// Occlusion repeat timer
[
    QGVAR(occlusion_repeatTimer),
    "SLIDER",
    [LLSTRING(SETTING_occlusion_repeatTimer), LLSTRING(SETTING_occlusion_repeatTimer_DESC)],
    [CBA_SETTINGS_CAT, ELSTRING(GUI,SubCategory_Basic)],
    [1, 1200, 60, 0],
    true
] call CBA_fnc_addSetting;

// Set period during which patient cannot get another occlusion after last occlusion was cleared, disabled if 0
[
    QGVAR(occlusion_cooldownPeriod),
    "SLIDER",
    [LLSTRING(SETTING_occlusion_cooldownPeriod), LLSTRING(SETTING_occlusion_cooldownPeriod_DESC)],
    [CBA_SETTINGS_CAT, ELSTRING(GUI,SubCategory_Basic)],
    [0, 1200, 6, 1],
    true
] call CBA_fnc_addSetting;

// Succes for headturning
[
    QGVAR(probability_headturning),
    "SLIDER",
    [LLSTRING(SUCCES_HEADTURNING),LLSTRING(SUCCES_HEADTURNING_DESC)],
    [CBA_SETTINGS_CAT, ELSTRING(GUI,SubCategory_Basic)],
    [1, 100, 50, 0],
    true
] call CBA_fnc_addSetting;

// Settable action time for Head turning
[
    QGVAR(HeadTurn_Interval),
    "SLIDER",
    [LLSTRING(SETTING_HeadTurning_Interval), LLSTRING(SETTING_HeadTurning_Interval_DESC)],
    [CBA_SETTINGS_CAT, ELSTRING(GUI,SubCategory_Basic)],
    [1, 30, 3, 0],
    true
] call CBA_fnc_addSetting;

// Blocks head turning if patient has Guedel Tube or KingLT inserted
[
    QGVAR(block_headTurning_ifAirwayItem),
    "CHECKBOX",
    [LLSTRING(BLOCK_HEADTURNING),LLSTRING(BLOCK_HEADTURNING_DESC)],
    [CBA_SETTINGS_CAT, ELSTRING(GUI,SubCategory_Basic)],
    [true],
    true
] call CBA_fnc_addSetting;

// airway puking sound yes or no?
// somebody told me that the sound which is played then someone is puking is super annoying and now you can remove it easily
[
    QGVAR(checkbox_puking_sound),
    "CHECKBOX",
    [LLSTRING(SETTING_puking_sound), LLSTRING(SETTING_puking_sound_DESC)],
    [CBA_SETTINGS_CAT, ELSTRING(GUI,SubCategory_Basic)],
    [true],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(string_exit),
    "LIST",
    ["keko_wasPunched string", LLSTRING(SETTING_exit)],
    [CBA_SETTINGS_CAT, ELSTRING(GUI,SubCategory_Basic)],
    [["", "keko_wasPunched"], ["", "keko_wasPunched"], 0],
    true
] call CBA_fnc_addSetting;

//Settable list for using Larynxtubus per medical class
[
    QGVAR(medLvl_Larynxtubus),
    "LIST",
    [LLSTRING(ALLOW_LARYNXTUBUS),LLSTRING(ALLOW_LARYNXTUBUS_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Items)],
    [[0, 1, 2], ["STR_ACE_Medical_Treatment_Anyone", "STR_ACE_Medical_Treatment_Medics", "STR_ACE_Medical_Treatment_Doctors"], 0],
    true
] call CBA_fnc_addSetting;

//Settable list for using Guedeltubus per medical class
[
    QGVAR(medLvl_Guedeltubus),
    "LIST",
    [LLSTRING(ALLOW_GUEDELTUBUS),LLSTRING(ALLOW_GUEDELTUBUS_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Items)],
    [[0, 1, 2], ["STR_ACE_Medical_Treatment_Anyone", "STR_ACE_Medical_Treatment_Medics", "STR_ACE_Medical_Treatment_Doctors"], 0],
    true
] call CBA_fnc_addSetting;

//Settable list for using Accuvac per medical class
[
    QGVAR(medLvl_Accuvac),
    "LIST",
    [LLSTRING(ALLOW_ACCUVAC),LLSTRING(ALLOW_ACCUVAC_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Suction)],
    [[0, 1, 2], ["STR_ACE_Medical_Treatment_Anyone", "STR_ACE_Medical_Treatment_Medics", "STR_ACE_Medical_Treatment_Doctors"], 0],
    true
] call CBA_fnc_addSetting;

// Settable action time for Accuvac
[
    QGVAR(Accuvac_time),
    "SLIDER",
    [LLSTRING(TIME_ACCUVAC),LLSTRING(TIME_ACCUVAC_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Suction)],
    [1, 30, 8, 0],
    true
] call CBA_fnc_addSetting;

//Settable list for using Manual Suction Pump per medical class
[
    QGVAR(medLvl_Suction),
    "LIST",
    [LLSTRING(ALLOW_SUCTION),LLSTRING(ALLOW_SUCTION_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Suction)],
    [[0, 1, 2], ["STR_ACE_Medical_Treatment_Anyone", "STR_ACE_Medical_Treatment_Medics", "STR_ACE_Medical_Treatment_Doctors"], 0],
    true
] call CBA_fnc_addSetting;

// Settable action time for Manual Suction Pump
[
    QGVAR(Suction_time),
    "SLIDER",
    [LLSTRING(TIME_SUCTION),LLSTRING(TIME_SUCTION_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Suction)],
    [1, 30, 12, 0],
    true
] call CBA_fnc_addSetting;

// Reuse Item checkbox for Manual Suction Pump
[
    QGVAR(Suction_reuse),
    "CHECKBOX",
    [LLSTRING(SUCTION_REUSE),LLSTRING(SUCTION_REUSE_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Suction)],
    [false],
    true
] call CBA_fnc_addSetting;

// Settable action time for Larynxtubus
[
    QGVAR(Larynxtubus_time),
    "SLIDER",
    [LLSTRING(TIME_LARYNXTUBUS),LLSTRING(TIME_LARYNXTUBUS_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Items)],
    [1, 10, 3, 0],
    true
] call CBA_fnc_addSetting;

// Settable action time for Guedeltubus
[
    QGVAR(Guedeltubus_time),
    "SLIDER",
    [LLSTRING(TIME_GUEDELTUBUS),LLSTRING(TIME_GUEDELTUBUS_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Items)],
    [1, 20, 6, 0],
    true
] call CBA_fnc_addSetting;

// Enable reuasble Larynxtubus & Guedeltubus
[
    QGVAR(ReusableAirwayItems),
    "CHECKBOX",
    [LLSTRING(Reusable_AirwayItems),LLSTRING(Reusable_AirwayItems_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Items)],
    [false],
    true
] call CBA_fnc_addSetting;

// Settable action time for Head overstretching
[
    QGVAR(Hyperextend_Time),
    "SLIDER",
    [LLSTRING(Hyperextend_Time), LLSTRING(Hyperextend_Time_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_RecoveryPositionHyperextend)],
    [1, 10, 3, 0],
    true
] call CBA_fnc_addSetting;

// Settable action time for Recovery position
[
    QGVAR(RecoveryPosition_Time),
    "SLIDER",
    [LLSTRING(SETTING_RecoveryPosition_Time), LLSTRING(SETTING_RecoveryPosition_Time_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_RecoveryPositionHyperextend)],
    [1, 60, 6, 0],
    true
] call CBA_fnc_addSetting;

// Settable action time for Cancel recovery position
[
    QGVAR(CancelRecoveryPosition_Time),
    "SLIDER",
    [LLSTRING(SETTING_CancelRecoveryPosition_Time), LLSTRING(SETTING_CancelRecoveryPosition_Time_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_RecoveryPositionHyperextend)],
    [1, 60, 3, 0],
    true
] call CBA_fnc_addSetting;

// Settable maximum time required for occlusion to be cleared from patient in recovery position
[
    QGVAR(RecoveryPosition_TimeToDrain),
    "SLIDER",
    [LLSTRING(SETTING_RecoveryPosition_TimeToDrain), LLSTRING(SETTING_RecoveryPosition_TimeToDrain_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_RecoveryPositionHyperextend)],
    [0, 30, 10, 0],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(autoTriage),
    "CHECKBOX",
    [LLSTRING(AutoTriage),LLSTRING(AutoTriage_Desc)],
    [CBA_SETTINGS_CAT, ELSTRING(GUI,SubCategory_Basic)],
    [true],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(incorrectPlacement_enable),
    "CHECKBOX",
    [LLSTRING(SETTING_incorrectPlacement_enable), LLSTRING(SETTING_incorrectPlacement_enable_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Complications)],
    [true],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(probability_incorrectPlacement),
    "SLIDER",
    [LLSTRING(SETTING_probability_incorrectPlacement), LLSTRING(SETTING_probability_incorrectPlacement_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Complications)],
    [0, 100, 15, 0],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(incorrectPlacement_desaturationRate),
    "SLIDER",
    [LLSTRING(SETTING_incorrectPlacement_desaturationRate), LLSTRING(SETTING_incorrectPlacement_desaturationRate_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Complications)],
    [0.1, 10, 1, 1],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(leak_enable),
    "CHECKBOX",
    [LLSTRING(SETTING_leak_enable), LLSTRING(SETTING_leak_enable_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Complications)],
    [true],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(probability_leak),
    "SLIDER",
    [LLSTRING(SETTING_probability_leak), LLSTRING(SETTING_probability_leak_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Complications)],
    [0, 100, 15, 0],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(leak_lowestSpO2),
    "SLIDER",
    [LLSTRING(SETTING_leak_lowestSpO2), LLSTRING(SETTING_leak_lowestSpO2_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Complications)],
    [50, 100, 90, 0],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(leak_desaturationRate),
    "SLIDER",
    [LLSTRING(SETTING_leak_desaturationRate), LLSTRING(SETTING_leak_desaturationRate_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Complications)],
    [0.1, 10, 1, 1],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(leak_volumeLoss),
    "SLIDER",
    [LLSTRING(SETTING_leak_volumeLoss), LLSTRING(SETTING_leak_volumeLoss_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Complications)],
    [0, 100, 50, 0],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(requireConfirmation),
    "CHECKBOX",
    [LLSTRING(SETTING_requireConfirmation), LLSTRING(SETTING_requireConfirmation_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Complications)],
    [false],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(burn_enable),
    "CHECKBOX",
    [LLSTRING(SETTING_burn_enable), LLSTRING(SETTING_burn_enable_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Complications)],
    [true],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(probability_inhalationInjury),
    "SLIDER",
    [LLSTRING(SETTING_probability_inhalationInjury), LLSTRING(SETTING_probability_inhalationInjury_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Complications)],
    [0, 100, 30, 0],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(burn_insertionSuccess),
    "SLIDER",
    [LLSTRING(SETTING_burn_insertionSuccess), LLSTRING(SETTING_burn_insertionSuccess_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Complications)],
    [0, 100, 40, 0],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(burn_rollInterval),
    "SLIDER",
    [LLSTRING(SETTING_burn_rollInterval), LLSTRING(SETTING_burn_rollInterval_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Complications)],
    [1, 120, 10, 0],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(burn_severityGain),
    "SLIDER",
    [LLSTRING(SETTING_burn_severityGain), LLSTRING(SETTING_burn_severityGain_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Complications)],
    [1, 100, 35, 0],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(burn_lungInjury),
    "SLIDER",
    [LLSTRING(SETTING_burn_lungInjury), LLSTRING(SETTING_burn_lungInjury_DESC)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Complications)],
    [0, 100, 50, 0],
    true
] call CBA_fnc_addSetting;
