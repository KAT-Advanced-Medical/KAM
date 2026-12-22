# **Training Computer & Patient Spots**

The training addon lets you practise KAM treatment on AI patients without having to wound anyone by hand. You place a **KAM Training Computer**, and through its ACE interaction menu you spawn patients, give them exactly the injuries you want to practise, or follow a step-by-step guided training.

There are two objects:

| Object | Classname | Purpose |
| ----- | ----- | ----- |
| **KAM Training Computer** | `kat_training_computer` | Spawns patients, applies injuries and runs the guided training. All of it is done through the ACE interaction menu. |
| **KAM Training Patient Spot** | `kat_training_patientSpot` | A ground sheet that marks where a patient is spawned. Every spot near a computer lets it spawn one more patient. |

{% hint style="info" %}
**Ready-made mission:** the main menu has a **KAM Medical Training** mission under *Tutorials*. It already has a training computer, a patient spot and supply crates, so you can start practising straight away.
{% endhint %}

---

## 🛠️ Setting Up

1. Place a **KAM Training Computer** in the Eden editor or as Zeus. Searching for its name in the asset browser is the quickest way to find it.
2. Optionally place one or more **KAM Training Patient Spots** within **25 metres** of the computer, where you want patients to lie. The direction of a spot is the direction its patient faces.
3. Put the medical equipment you want to practise with in crates or in players' inventories. The computer does not hand out any items.

Mission makers can also create both objects by script with their classnames, for example:

```sqf
private _computer = createVehicle ["kat_training_computer", _position, [], 0, "CAN_COLLIDE"];
private _spot = createVehicle ["kat_training_patientSpot", _computer getPos [3, getDir _computer], [], 0, "CAN_COLLIDE"];
```

Patients are spawned as `B_Soldier_F` by default. To use another unit class, set it on the computer:

```sqf
_computer setVariable ["kat_training_patientClass", "C_man_1", true];
```

Every player can use any computer. Several computers can be used in the same mission; each one keeps track of its own patients.

---

## 🛏️ Patient Spots

Patient spots decide **where** patients appear and **how many** can be spawned at once.

* **No spots near the computer:** a single patient is spawned 2 metres behind the player who used the computer.
* **One or more spots:** each patient is spawned on a free spot, nearest to the computer first. The number of free spots is the maximum you can spawn at once. One spot allows 1 patient, eight spots allow up to 8.
* **When a spot is free:** a spot stays taken while its patient is alive and lying within 1.5 metres of it. It becomes free again once its patient is deleted, dies, or is moved away from it (for example by dragging or carrying).
* If every spot is taken, the computer shows *No free patient spot* and spawns nothing. Delete patients or move them off their spots first.

{% hint style="warning" %}
**Note:** patient spots cannot be dragged or carried with ACE. Place them where you want them in the editor or as Zeus.
{% endhint %}

---

## 💻 Using the Computer

Walk up to the computer (within 3 metres) and open the ACE interaction menu on it (default: **Windows key**). Everything is under **KAM Training Computer**.

### Spawn patient

Pick how badly wounded the patient should be:

| Severity | What the patient gets |
| ----- | ----- |
| **Healthy** | No injuries. Use this to add injuries yourself. |
| **Lightly wounded** | 1-2 light wounds on the limbs. |
| **Moderately wounded** | 3-4 wounds on the limbs and torso. |
| **Severely wounded** | 4-6 wounds anywhere on the body, a fracture and a pneumothorax. |
| **Critically wounded** | 6-8 heavy wounds, two fractures, a tension pneumothorax or hemopneumothorax, and unconsciousness. |

Wound types and locations are random, so the same severity gives a different patient every time. Head wounds are kept below the lethal limit.

Selecting a severity spawns **one** patient. To spawn several, open the severity instead and choose **Patients: 1** up to the number of free spots. Injuries are applied about a second after the patients appear.

The last patient spawned becomes the **selected patient**. All injury options below are applied to the selected patient.

### Injuries for the selected patient

These options only appear while the selected patient is alive.

| Option | Choices |
| ----- | ----- |
| **Add random wounds** | Adds the wounds of a severity (Lightly to Critically wounded) to the patient. |
| **Add wound** | Body part → type (Gunshot, Shrapnel, Explosion, Stab, Blunt trauma, Burn) → strength (Light, Medium, Heavy). |
| **Add fracture** | Limb → Simple, Compound or Comminuted fracture. |
| **Chest injury** | Pneumothorax, Tension pneumothorax, Hemopneumothorax, Cardiac tamponade (develops over time). |
| **Cardiac arrest** | Asystole, Pulseless electrical activity, Ventricular fibrillation, Ventricular tachycardia. The patient goes into cardiac arrest with that rhythm. |
| **Airway** | Airway obstruction or occlusion. The patient is knocked unconscious first, because airway problems only matter on an unconscious patient. |

See [Breathing & Thorax Injuries](../Respiratory/02_breathing_injuries.md), [Airways Management](../Respiratory/01_airways_and_lungs.md), [Cardiac Arrest Treatment & AED Manual](../Cardiac/02_aed_manual.md) and [Surgery & Fracture Care](../Surgery/01_introduction.md) for how to treat each of them.

### Patient

Appears while the computer has at least one living patient.

| Option | What it does |
| ----- | ----- |
| **Select patient** | Lists all patients of this computer by name. The current one is marked *(selected)*. |
| **Knock unconscious** | Puts the selected patient into unconsciousness. |
| **Full heal** | Fully heals the selected patient, so you can reuse them. |
| **Delete selected patient** | Removes the selected patient and selects the next one. |
| **Delete all patients** | Removes every patient of this computer and frees all spots. |

{% hint style="info" %}
**Note:** training patients do not move, fight or treat their own wounds, and they never bandage each other. Whatever you leave untreated stays untreated.
{% endhint %}

---

## 🎓 Guided Training

**Guided training → Start guided training** spawns a patient and walks you through treating them in the MARCH order. A hint in the corner of the screen explains each step and stays until you have done it. Then the next step starts and gives the patient a new injury.

| Step | What you practise |
| :---: | ----- |
| 1 | Reaching the casualty and preparing equipment. |
| 2 | **M** - Stopping massive bleeding with tourniquets. |
| 3 | **A** - Removing an airway occlusion with the Accuvac or the manual suction pump. |
| 4 | **A** - Securing the airway with a King LT. |
| 5 | **R** - Listening to the chest with the stethoscope. |
| 6 | **R** - Applying a chest seal. |
| 7 | **R** - Listening again: needle decompression if the sound is the same, AAT drain if it has changed. |
| 8 | **C** - Bandaging the wounds, removing tourniquets, IV/IO access, TXA and fluids. |
| 9 | **C** - Cardiac arrest: checking for a real pulse and attaching AED or AED-X pads. |
| 10 | **C** - Treating a shockable rhythm (VF) with shocks, CPR and medication. |
| 11 | **C** - Treating a non-shockable rhythm (asystole) with CPR and epinephrine. |

Things to know about the guided training:

* Bring the equipment listed in the first hint: tourniquets, bandages, a suction device, a King LT, a stethoscope, chest seals, NCD and AAT kits, an AED or AED-X, an IV or IO kit and medication.
* The patient stays **unconscious** for the whole training.
* In step 5 the patient randomly gets either a tension pneumothorax or a hemopneumothorax. Both sound the same until the chest is sealed, so listen again after the chest seal to find out which one it is.
* During the cardiac steps a **heart rhythm chart** appears on the left of the screen, showing what each rhythm looks like on the monitor and whether to shock it.
* The patient will not die from the cardiac arrest timer during the training, so you have time to read. They can still bleed out, which ends the training.
* The cardiac steps assume KAM's advanced rhythm setting is enabled (the default).
* Only one guided training can run per player at a time. Use **Stop guided training** to end it early; the patient is left as they are.

---

## ❓ Troubleshooting

| Problem | Solution |
| ----- | ----- |
| *No free patient spot* | All spots near the computer are taken. Delete patients, or move them more than 1.5 metres away from their spots. |
| Only one patient can be spawned | Only one free spot is within 25 metres of the computer, or there are no spots at all. Place more spots. |
| Injury options are missing | There is no living selected patient. Spawn a patient or select another one under **Patient → Select patient**. |
| A guided training step does not advance | Read the hint again: some steps need a specific item, for example a King LT rather than a Guedel tube, or listening with the stethoscope. |
