// Where each prop sits on the body.
// Position is relative to the bone and rotates with it.
// Axes in upright rest pose: X = right, Y = forward, Z = up.
// dir / up are the model's +Y / +Z axes in that frame.
//
// id -> [model, bone, position, dir, up, scale, vest offset along dir]
GVAR(props) = createHashMapFromArray [
    // The "head" point is not centred: the lips are at about [-0.06, 0.005, 0.045] from it.
    // Own model, ends inside the mouth so that nothing shows through the neck. Goes in 28 degrees
    // downwards, origin at the end of the connector like bvmTube.
    ["kingLT", [QPATHTOF_MODEL(data\king_lt.p3d), "head",
        [-0.062, 0.052, 0.071], [0, 0.883, 0.469], [0, -0.469, 0.883], 1, 0]],
    // Model: flange at -Z, tip at +Z curving to +Y. Oversized, so it is scaled down.
    // Tilted with the face, so the whole flange stays in front of the lips.
    ["guedel", [QPATHTOEF_MODEL(airway,models\guedel\guedel.p3d), "head",
        [-0.06, -0.024, 0.053], [0, -0.139, -0.990], [0, -0.990, 0.139], 0.7, 0]],
    // Model: finger opening at +Z. About twice real size, so it is scaled down.
    // Sits on the index finger, which is 2 cm behind the "middle1" point.
    // Own models. Mask between nose and mouth; tube version on the end of the King LT's connector
    ["bvmMask", [QPATHTOF_MODEL(data\bvm_mask.p3d), "head",
        [-0.058, 0.006, 0.062], [0, 1, 0], [0, 0, 1], 1, 0]],
    ["bvmTube", [QPATHTOF_MODEL(data\bvm_tube.p3d), "head",
        [-0.062, 0.052, 0.071], [0, 0.883, 0.469], [0, -0.469, 0.883], 1, 0]],
    // Other types of BVM: same places
    ["bvmMaskPocket", [QPATHTOF_MODEL(data\bvm_mask_pocket.p3d), "head",
        [-0.058, 0.006, 0.062], [0, 1, 0], [0, 0, 1], 1, 0]],
    ["bvmTubePocket", [QPATHTOF_MODEL(data\bvm_tube_pocket.p3d), "head",
        [-0.062, 0.052, 0.071], [0, 0.883, 0.469], [0, -0.469, 0.883], 1, 0]],
    ["bvmMaskOxygen", [QPATHTOF_MODEL(data\bvm_mask_oxygen.p3d), "head",
        [-0.058, 0.006, 0.062], [0, 1, 0], [0, 0, 1], 1, 0]],
    ["bvmTubeOxygen", [QPATHTOF_MODEL(data\bvm_tube_oxygen.p3d), "head",
        [-0.062, 0.052, 0.071], [0, 0.883, 0.469], [0, -0.469, 0.883], 1, 0]],
    // On the ground next to the head, placed by fnc_placeOxygen
    ["tank150", [QPATHTOF_MODEL(data\tank_150.p3d), "ground"]],
    ["tank300", [QPATHTOF_MODEL(data\tank_300.p3d), "ground"]],
    ["pulseOxLeft", [QPATHTOEF_MODEL(breathing,models\pulseox\pulseox.p3d), "lefthandmiddle1",
        [-0.048, -0.023, -0.063], [0.819, 0, -0.573], [0.573, 0, 0.819], 0.65, 0]],
    ["pulseOxRight", [QPATHTOEF_MODEL(breathing,models\pulseox\pulseox.p3d), "righthandmiddle1",
        [0.048, -0.023, -0.063], [-0.819, 0, -0.573], [-0.573, 0, 0.819], 0.65, 0]],
    // Own model: back face at the origin, +Y points away from the skin.
    // The chest slopes backwards towards the shoulders, so the upper pad is tilted.
    ["padRight", [QPATHTOF_MODEL(data\aed_pad_right.p3d), "spine3",
        [0.085, 0.119, 0.05], [0.188, 0.955, 0.230], [-0.044, -0.226, 0.973], 1, 0.055]],
    ["padLeft", [QPATHTOF_MODEL(data\aed_pad_left.p3d), "spine3",
        [-0.139, 0.071, -0.11], [-0.85, 0.527, 0], [0, 0, 1], 1, 0.072]],
    ["chestSeal", [QPATHTOF_MODEL(data\chest_seal.p3d), "spine3",
        [-0.08, 0.125, 0.02], [-0.17, 0.975, 0.14], [0.024, -0.138, 0.99], 0.9, 0.055]],
    // KAT allows the IO (FAST1) on the body only: top of the sternum
    ["ioSternal", [QPATHTOF_MODEL(data\io_sternal.p3d), "spine3",
        [0, 0.1, 0.11], [0, 0.807, 0.59], [0, -0.59, 0.807], 1, 0.055]],
    // Limb props: own models, wrapped around +Z (towards the torso) with their outside at +Y.
    ["tourniquetLeftArm", [QPATHTOF_MODEL(data\tourniquet_arm.p3d), ["leftshoulder", "lelbow", "spine3"],
        [0, -0.033, -0.125], [0, 1, 0], [0, 0, 1], 1, 0]],
    ["tourniquetRightArm", [QPATHTOF_MODEL(data\tourniquet_arm.p3d), ["rightshoulder", "relbow", "spine3"],
        [0, -0.033, -0.125], [0, 1, 0], [0, 0, 1], 1, 0]],
    // Vitals monitor: blood pressure cuff below the tourniquet, clip where the pulse oximeter goes
    ["cuffLeft", [QPATHTOF_MODEL(data\cuff.p3d), ["leftshoulder", "lelbow", "spine3"],
        [0, -0.033, -0.19], [0, 1, 0], [0, 0, 1], 1, 0]],
    ["cuffRight", [QPATHTOF_MODEL(data\cuff.p3d), ["rightshoulder", "relbow", "spine3"],
        [0, -0.033, -0.19], [0, 1, 0], [0, 0, 1], 1, 0]],
    ["clipLeft", [QPATHTOF_MODEL(data\spo2_clip.p3d), "lefthandmiddle1",
        [-0.048, -0.023, -0.063], [0.819, 0, -0.573], [0.573, 0, 0.819], 1, 0]],
    ["clipRight", [QPATHTOF_MODEL(data\spo2_clip.p3d), "righthandmiddle1",
        [0.048, -0.023, -0.063], [-0.819, 0, -0.573], [-0.573, 0, 0.819], 1, 0]],
    // AEDs that a medic uses from the inventory, placed by fnc_placeMonitors. Same models as when placed;
    // two slots per class so two medics with the same AED type do not share one prop
    ["kat_AED_0", ["a3\structures_f_epa\items\medical\defibrillator_f.p3d", "ground"]],
    ["kat_AED_1", ["a3\structures_f_epa\items\medical\defibrillator_f.p3d", "ground"]],
    ["kat_X_AED_0", [QPATHTOEF_MODEL(circulation,models\aedx\aedx.p3d), "ground"]],
    ["kat_X_AED_1", [QPATHTOEF_MODEL(circulation,models\aedx\aedx.p3d), "ground"]],
    // Upper thigh
    ["tourniquetLeftLeg", [QPATHTOF_MODEL(data\tourniquet_leg.p3d), "leftupleg",
        [0.008, -0.002, -0.152], [0, 1, 0], [0.06, 0, 0.998], 1, 0]],
    ["tourniquetRightLeg", [QPATHTOF_MODEL(data\tourniquet_leg.p3d), "rightupleg",
        [-0.008, -0.002, -0.152], [0, 1, 0], [-0.06, 0, 0.998], 1, 0]],
    // Bandages: own models, %1 is the amount of blood and %2 the variant, see fnc_getModel. Arm: middle of the forearm, leg: between tourniquet and IV
    ["bandageHead", [QPATHTOF_MODEL(data\bandage_head_%1_%2.p3d), "head",
        [-0.051, -0.095, 0.182], [0, 0.995, 0.105], [0, -0.105, 0.995], 1, 0]],
    // The belly does not follow the chest when lying, so the frame runs from chest to pelvis
    ["bandageBody", [QPATHTOF_MODEL(data\bandage_body_%1_%2.p3d), ["spine3", "pelvis", "leftupleg", "rightupleg"],
        [0.004, 0.011, -0.195], [0, 1, 0], [0, 0, 1], 1, 0]],
    ["bandageBodyVest", [QPATHTOF_MODEL(data\bandage_body_vest_%1_%2.p3d), ["spine3", "pelvis", "leftupleg", "rightupleg"],
        [0.004, 0.037, -0.195], [0, 1, 0], [0, 0, 1], 1, 0]],
    ["bandageLeftArm", [QPATHTOF_MODEL(data\bandage_arm_%1_%2.p3d), "leftforearm",
        [-0.095, 0.006, -0.131], [0, 1, 0], [0.756, 0, 0.655], 1, 0]],
    ["bandageRightArm", [QPATHTOF_MODEL(data\bandage_arm_%1_%2.p3d), "rightforearm",
        [0.095, 0.006, -0.131], [0, 1, 0], [-0.756, 0, 0.655], 1, 0]],
    ["bandageLeftLeg", [QPATHTOF_MODEL(data\bandage_leg_%1_%2.p3d), "leftupleg",
        [0.004, 0.003, -0.222], [0, 1, 0], [0.06, 0, 0.998], 1, 0]],
    ["bandageRightLeg", [QPATHTOF_MODEL(data\bandage_leg_%1_%2.p3d), "rightupleg",
        [-0.004, 0.003, -0.222], [0, 1, 0], [-0.06, 0, 0.998], 1, 0]],
    // Crook of the arm
    ["ivLeftArm", [QPATHTOF_MODEL(data\iv.p3d), "leftforearm",
        [-0.022, 0.06, -0.067], [0, 1, 0], [0.756, 0, 0.655], 1, 0]],
    ["ivRightArm", [QPATHTOF_MODEL(data\iv.p3d), "rightforearm",
        [0.022, 0.06, -0.067], [0, 1, 0], [-0.756, 0, 0.655], 1, 0]],
    // Front of the thigh, clear of the tourniquet
    ["ivLeftLeg", [QPATHTOF_MODEL(data\iv.p3d), "leftupleg",
        [0, 0.095, -0.3], [0, 1, 0], [0, 0, 1], 1, 0]],
    ["ivRightLeg", [QPATHTOF_MODEL(data\iv.p3d), "rightupleg",
        [0, 0.095, -0.3], [0, 1, 0], [0, 0, 1], 1, 0]]
];

// Number of bandage variants per blood level
GVAR(bandageVariants) = 4;

// Wounds: what usually causes them, and how much a wound of damage 1 counts for the severity of a body part
GVAR(woundClasses) = createHashMapFromArray [
    ["abrasion", ["crash", 0.3]], ["avulsion", ["fragment", 1.1]], ["contusion", ["bruise", 0]], ["crush", ["crash", 0.6]],
    ["cut", ["fragment", 0.7]], ["laceration", ["crash", 0.7]], ["velocitywound", ["bullet", 1]],
    ["puncturewound", ["fragment", 0.8]], ["thermalburn", ["burn", 1]], ["kat_chemicalburn", ["burn", 0.7]]
];
GVAR(woundTypes) = nil; // the same by class id, filled on first use
// Severity 1 to 4, bandages look the same from 3 on. 2 starts where ACE calls a single velocity wound medium (damage 0.41)
GVAR(woundSteps) = [0.05, 0.4, 1.9, 3.2];

// Chains of short pieces, formed by fnc_placeHose. id -> [model, length of a piece]
GVAR(hoses) = createHashMapFromArray [
    ["hose", [QPATHTOF_MODEL(data\hose.p3d), 0.05]], // from the oxygen tank to the BVM
    ["cable_padRight", [QPATHTOF_MODEL(data\cable_pad.p3d), 0.1]],
    ["cable_padLeft", [QPATHTOF_MODEL(data\cable_pad.p3d), 0.1]],
    ["cable_cuffLeft", [QPATHTOF_MODEL(data\cable_cuff.p3d), 0.1]],
    ["cable_cuffRight", [QPATHTOF_MODEL(data\cable_cuff.p3d), 0.1]],
    ["cable_clipLeft", [QPATHTOF_MODEL(data\cable_spo2.p3d), 0.1]],
    ["cable_clipRight", [QPATHTOF_MODEL(data\cable_spo2.p3d), 0.1]]
];

// IV poles, bags and lines. Slots: two bags on each side of the patient
{GVAR(props) set ["ivPole" + _x, [QPATHTOF_MODEL(data\iv_pole.p3d), "ground"]]} forEach ["L", "R"];
{
    private _slot = _x;
    {
        private _fluid = _x;
        {
            for "_level" from 1 to 4 do {
                GVAR(props) set [format ["ivBag%1_%2_%3_%4", _slot, _fluid, _x, _level],
                    [format [QPATHTOF_MODEL(data\iv_bag_%1_%2_%3.p3d), _fluid, _x, _level], "ground"]];
            };
        } forEach [250, 500, 1000];
        GVAR(hoses) set [format ["line%1_%2", _slot, _fluid], [format [QPATHTOF_MODEL(data\iv_line_%1.p3d), _fluid], 0.08]];
    } forEach ["saline", "blood", "plasma"];
} forEach ["L1", "L2", "R1", "R2"];

// Centre of the device and where its cables start, with the screen of the AED-X at +Y
GVAR(monitorModels) = createHashMapFromArray [
    ["kat_AED", [[0.087, -0.031, 0.073], createHashMapFromArray [
        ["padRight", [0.067, 0.09, 0.05]], ["padLeft", [0.107, 0.09, 0.05]]
    ]]],
    ["kat_X_AED", [[0, 0, 0.149], createHashMapFromArray [
        ["padRight", [0.17, 0.1, 0.1]], ["padLeft", [0.2, 0.1, 0.12]],
        ["cuffLeft", [-0.2, 0.1, 0.12]], ["cuffRight", [-0.2, 0.1, 0.12]],
        ["clipLeft", [-0.17, 0.1, 0.1]], ["clipRight", [-0.17, 0.1, 0.1]]
    ]]]
];

// Hose/cable attachment points and exit directions in model space
GVAR(hoseEnds) = createHashMapFromArray [
    ["tank150", [[-0.05, 0.048, 0.235], [0, 0, 1]]],
    ["tank300", [[-0.05, 0.057, 0.303], [0, 0, 1]]],
    ["bvmMaskOxygen", [[0, 0.195, 0.218], [0, -0.8, 0.6]]],
    ["pad", [[0, 0.004, -0.065], [0, 1, -0.5]]],
    ["cuf", [[0.02, 0.09, -0.058], [0, 0.3, -1]]],
    ["cli", [[0, 0.016, 0.024], [0, 0.5, 1]]],
    ["iv", [[0.025, 0.001, 0.018], [0, 0, 1]]],
    ["ioSternal", [[0.026, 0.007, -0.088], [0.3, 0.3, -0.9]]],
    ["bvmTubeOxygen", [[0, 0.229, 0.143], [0, -0.436, 0.9]]]
];

// Fixed order for cycling in the tuner
GVAR(propIds) = [
    "kingLT", "guedel", "bvmMask", "bvmTube", "bvmMaskPocket", "bvmTubePocket", "bvmMaskOxygen", "bvmTubeOxygen",
    "pulseOxLeft", "pulseOxRight", "padRight", "padLeft",
    "chestSeal", "ioSternal",
    "tourniquetLeftArm", "tourniquetRightArm", "tourniquetLeftLeg", "tourniquetRightLeg",
    "cuffLeft", "cuffRight", "clipLeft", "clipRight",
    "ivLeftArm", "ivRightArm", "ivLeftLeg", "ivRightLeg",
    "bandageHead", "bandageBody", "bandageBodyVest", "bandageLeftArm", "bandageRightArm", "bandageLeftLeg", "bandageRightLeg"
];

// Props placed between two joints, which need repositioning on every frame
GVAR(jointPropIds) = GVAR(propIds) select {((GVAR(props) get _x) select 1) isEqualType []};

// fnc_follow only places the props of a patient again when one of these has moved
GVAR(joints) = [
    "pilot", "spine3", "pelvis", "leftshoulder", "rightshoulder", "lelbow", "relbow",
    "lwrist", "rwrist", "leftupleg", "rightupleg", "lknee", "rknee"
] apply {[_x, "Memory"]};

// What a prop has to be fitted to, see fnc_fitKey. Everything else depends on the uniform
GVAR(sameIds) = GVAR(propIds) select {
    ((GVAR(props) get _x) select 1) isEqualTo "head" && {_x != "bandageHead"}
        || {_x in ["pulseOxLeft", "pulseOxRight", "clipLeft", "clipRight"]}
};
GVAR(chestIds) = ["padRight", "padLeft", "chestSeal", "ioSternal", "bandageBodyVest"];

// Slider in the settings that moves a prop, and the radius of props around a limb or the torso (0: flat)
GVAR(fitGroups) = createHashMapFromArray [
    ["tourniquetLeftArm", [QGVAR(fitArms), 0.078]], ["tourniquetRightArm", [QGVAR(fitArms), 0.078]],
    ["cuffLeft", [QGVAR(fitArms), 0.079]], ["cuffRight", [QGVAR(fitArms), 0.079]],
    ["bandageLeftArm", [QGVAR(fitArms), 0.056]], ["bandageRightArm", [QGVAR(fitArms), 0.056]],
    ["ivLeftArm", [QGVAR(fitArms), 0]], ["ivRightArm", [QGVAR(fitArms), 0]],
    ["tourniquetLeftLeg", [QGVAR(fitLegs), 0.103]], ["tourniquetRightLeg", [QGVAR(fitLegs), 0.103]],
    ["bandageLeftLeg", [QGVAR(fitLegs), 0.104]], ["bandageRightLeg", [QGVAR(fitLegs), 0.104]],
    ["ivLeftLeg", [QGVAR(fitLegs), 0]], ["ivRightLeg", [QGVAR(fitLegs), 0]],
    ["padRight", [QGVAR(fitChest), 0]], ["padLeft", [QGVAR(fitChest), 0]],
    ["chestSeal", [QGVAR(fitChest), 0]], ["ioSternal", [QGVAR(fitChest), 0]],
    ["bandageBody", [QGVAR(fitChest), 0.155]], ["bandageBodyVest", [QGVAR(fitChest), 0.19]]
];
