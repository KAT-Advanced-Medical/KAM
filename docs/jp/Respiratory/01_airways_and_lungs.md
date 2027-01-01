# **Airways Management & Lungs**

---

Airway management is a critical first step in casualty care. An occluded or obstructed airway will lead to rapid oxygen desaturation (SpO2 drop) and eventual cardiac arrest.

{% hint style="info" %}
For damage to the lungs themselves rather than the airway, see [Inhalation & Chemical Lung Injury](03_inhalation_injury.md) and [Breathing & Thorax Injuries](02_breathing_injuries.md).
{% endhint %}

## 🩺 Airways Management

| Status | Treatment | Sidenotes |
| :---: | ----- | ----- |
| **Occluded** | <ul><li>Accuvac</li><li>Head Turning</li><li>Recovery Position</li></ul> | Perform until successful. |
| **Obstructed** | <ul><li>Head Hyperextending</li><li>Recovery Position</li></ul> | Stay close to the patient while performing head hyperextending. |
| **Clear** | <ul><li>Guedel Tube</li><li>King LT</li><li>Recovery Position</li></ul> | Use one of the ways mentioned to maximize the chance of airways remaining clear. |

---

## 🩺 King LT Complications

Inserting a King LT does not always go to plan. Two things can go wrong, and neither is announced: you have to check the tube. A Guedel Tube is never misplaced and never leaks.

| Placement | What it does | Stethoscope / Inspect Chest | EtCO2 |
| :--- | :--- | :--- | :---: |
| **Correct** | Ventilation works normally | Equal breath sounds and chest rise | Normal |
| **Insufficient seal (leak)** | Part of every breath escapes. SpO2 falls to about 90%, even with oxygen | Weak breath sounds, air leaking past the seal | Low |
| **Misplaced (oesophagus)** | No air reaches the lungs and a BVM does nothing. SpO2 keeps falling until the patient dies | No breath sounds or chest rise | **0** |

### Checking the tube
*   **Auscultate** with the stethoscope, or use **Inspect Chest**. Both tell you the placement and note it in the patient's log.
*   **Capnography** gives it away as well: an EtCO2 of 0 on a patient with a pulse means the tube is in the wrong place.

### Fixing it
Use **Remove King LT** and insert a new one. A misplaced tube also does not clear an obstruction.

{% hint style="warning" %}
**Check every King LT right after inserting it.** SpO2 takes minutes to fall, so a good reading on the pulse oximeter does not prove that the tube is in place.
{% endhint %}

{% hint style="info" %}
Servers can require confirmation (*off by default*). A BVM and the connected oxygen tank then have no effect through a King LT until somebody has checked its placement.
{% endhint %}

---

## 🩺 Burned Airways

Burns can injure the airway. Every injury adds swelling, and staying in the fire makes it worse.

*   **Check Airway** shows *"Soot and swelling in the airway"*.
*   The more swollen the airway is, the more often inserting a **King LT or Guedel Tube fails**. The item is returned to you, so try again.
*   The smoke also damages the lungs, see [Inhalation & Chemical Lung Injury](03_inhalation_injury.md). Dexamethasone heals the lungs, but not the swelling.
*   Swelling lasts until a full heal or respawn.

---

## 🩺 Recovery Position

The recovery position prevents occlusions and obstructions from happening and clears the airway, but makes certain medical actions unavailable until the recovery position is canceled.

### Conditions for the action to appear (Unconscious Patient):
*   Not in recovery position
*   No Guedel Tube applied
*   No King LT applied
*   Not in a vehicle
*   Not on a stretcher / stretcher slot

### Actions that cancel the recovery position:
*   Carrying the patient
*   Dragging the patient
*   Putting the patient into a vehicle

### Medical actions/items blocked by the recovery position:
*   Guedel Tube / King LT placement
*   Accuvac suction
*   Chest Seal / AAT Kit application
*   Head Turning / Overstretching
*   AED application
*   CPR / Chest Compressions
*   FAST IO chest insertion

---

## 🩺 Cyanosis (Visual SpO2 Estimation)

Checking cyanosis is a visual way of estimating a patient's oxygen saturation (SpO2) without medical equipment. It can be checked on arms (without active tourniquets) or on the head. If enabled in settings, cyanosis levels will appear directly on the patient's injury list.

| Status | SpO2 level (Default Settings) | Visual Indicator |
| :---: | :---: | :---: |
| **No Cyanosis** | 90% – 100% | Normal skin tone |
| **Slight Cyanosis** | 75% – 89% | Mild blueish tint around lips/fingers |
| **Mild Cyanosis** | 66% – 74% | Clear blueish tint |
| **Severe Cyanosis** | 0% – 65% | Deep blue/grey skin tone |

---

## 📊 Settings

Under **CBA Settings → KAT - ADV Medical: Airway → Airway Complications**.

| Setting | Default | Range | What it does |
| :--- | :---: | :---: | :--- |
| Enable incorrect placement | on | on/off | A King LT can end up in the oesophagus |
| Probability of incorrect placement | 15 | 0–100 | Chance in percent per insertion |
| Desaturation speed with a misplaced tube | 1 | 0.1–10 | Multiplier for how fast SpO2 falls |
| Enable airway leakage | on | on/off | A correctly placed King LT can leak |
| Probability of an insufficient seal | 15 | 0–100 | Chance in percent that a correctly placed tube leaks |
| SpO2 with a leaking tube | 90 | 50–100 | SpO2 the patient falls to. Other injuries can lower it further. **100 disables the limit** |
| Desaturation speed with a leaking tube | 1 | 0.1–10 | Multiplier for how fast SpO2 falls |
| Air lost through a leak | 50 | 0–100 | Percentage of every breath that is lost. Lowers EtCO2, and raises PaCO2 if its simulation is enabled |
| Require confirmation of placement | **off** | on/off | Ventilation with a BVM needs a checked tube |
| Enable burn-related complications | on | on/off | Burns can injure the airway |
| Probability of inhalation injury | 30 | 0–100 | Chance in percent per roll while burning |
| Insertion success with severe swelling | 40 | 0–100 | Success chance at maximum swelling. Less swelling has a higher chance |
| Time between inhalation injury rolls | 10 | 1–120 | Seconds between two rolls |
| Airway swelling per injury | 35 | 1–100 | Average swelling in percent added by each injury |
| Lung injury from severe airway burns | 50 | 0–100 | Lung injury in percent at maximum swelling. **0 disables it** |
