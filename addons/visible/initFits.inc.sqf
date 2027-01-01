// Placements for uniforms, vests and headgear that the values in initProps.inc.sqf do not fit.
// Made with the in-game tuner: numpad 5 copies them in this format.
//
// "uniform:", "vest:" or "headgear:" and the path of its model, or "everybody" -> prop id -> [position, dir, up, scale]
GVAR(fits) = createHashMapFromArray ([
] apply {[_x select 0, createHashMapFromArray (_x select 1)]});
