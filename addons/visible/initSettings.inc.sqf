[
    QGVAR(enabled),
    "CHECKBOX",
    [LLSTRING(Setting_Enabled), LLSTRING(Setting_Enabled_Tooltip)],
    CBA_SETTINGS_CAT,
    true,
    false
] call CBA_fnc_addSetting;

[
    QGVAR(bandages),
    "CHECKBOX",
    [LLSTRING(Setting_Bandages), LLSTRING(Setting_Bandages_Tooltip)],
    CBA_SETTINGS_CAT,
    true,
    false
] call CBA_fnc_addSetting;

[
    QGVAR(distance),
    "SLIDER",
    [LLSTRING(Setting_Distance), LLSTRING(Setting_Distance_Tooltip)],
    CBA_SETTINGS_CAT,
    [5, 200, 50, 0],
    false
] call CBA_fnc_addSetting;

// Uniform fit offsets (cm)
[
    QGVAR(fitArms),
    "SLIDER",
    [LLSTRING(Setting_FitArms), LLSTRING(Setting_Fit_Tooltip)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Fit)],
    [-3, 10, 0, 1],
    false,
    {call FUNC(refresh)}
] call CBA_fnc_addSetting;

[
    QGVAR(fitLegs),
    "SLIDER",
    [LLSTRING(Setting_FitLegs), LLSTRING(Setting_Fit_Tooltip)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Fit)],
    [-3, 10, 0, 1],
    false,
    {call FUNC(refresh)}
] call CBA_fnc_addSetting;

[
    QGVAR(fitChest),
    "SLIDER",
    [LLSTRING(Setting_FitChest), LLSTRING(Setting_Fit_Tooltip)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Fit)],
    [-3, 10, 0, 1],
    false,
    {call FUNC(refresh)}
] call CBA_fnc_addSetting;

[
    QGVAR(fitVest),
    "SLIDER",
    [LLSTRING(Setting_FitVest), LLSTRING(Setting_Fit_Tooltip)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Fit)],
    [-3, 10, 0, 1],
    false,
    {call FUNC(refresh)}
] call CBA_fnc_addSetting;

[
    QGVAR(tuner),
    "CHECKBOX",
    [LLSTRING(Setting_Tuner), LLSTRING(Setting_Tuner_Tooltip)],
    [CBA_SETTINGS_CAT, LSTRING(SubCategory_Fit)],
    false,
    false
] call CBA_fnc_addSetting;
