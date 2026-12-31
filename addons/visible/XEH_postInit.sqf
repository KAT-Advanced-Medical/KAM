#include "script_component.hpp"

if (!hasInterface) exitWith {};

[LINKFUNC(update), 0.5] call CBA_fnc_addPerFrameHandler;
[LINKFUNC(follow)] call CBA_fnc_addPerFrameHandler;
["ace_treatmentSucceded", LINKFUNC(bvmStarted)] call CBA_fnc_addEventHandler;

private _action = [
    QGVAR(tuner),
    LLSTRING(Action_Tuner),
    "",
    {[_target] call FUNC(tunerStart)},
    {GVAR(tuner)}
] call ACEFUNC(interact_menu,createAction);
["CAManBase", 0, ["ACE_MainActions"], _action, true] call ACEFUNC(interact_menu,addActionToClass);
