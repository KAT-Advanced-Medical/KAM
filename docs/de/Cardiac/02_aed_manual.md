# **Cardiac Arrest Treatment & AED Manual**

4 different heart rhythms can be present while unconscious. They are listed in the order at which they occur:

| No. | Rhythm Type | Treatment | AED-X monitor (EKG) reading |
| :---: | ----- | :---: | ----- |
| - | Normal | Not needed | ![][image42] |
| 1 | **VT** - Ventricular Tachycardia  | Epinephrine\* Amiodarone\* Lidocaine\* \+ **Shock / CPR** | ![][image43] |
| 2 | **VF** - Ventricular Fibrillation | Epinephrine\* Amiodarone\* \+ **Shock /** **CPR** | ![][image44] |
| 3 | **PEA** - Pulseless Electrical Activity | Epinephrine\* \+ **CPR** | ![][image42] |
| 4 | Asystole | Epinephrine\* \+ **CPR** | ![][image45] |

{% hint style="info" %}
**Note:** Medications mentioned are not required for successful treatment, but they will boost the effectiveness of the treatment. In addition, take note of **Essential Values** (such as blood volume) as blood loss will affect the success rate of these treatments.
{% endhint %}

Exact EKG readings for sinus rhythm (Normal and PEA):

| Electric Pulse Frequency | AED-X Monitor (EKG) reading |
| :---: | ----- |
| **0 - 49** | ![][image46] |
| **50 - 69** | ![][image47] |
| **70 - 89** | ![][image42] |
| **90 - 109** | ![][image48] |
| **110 - 129** | ![][image49] |
| **\> 130** | ![][image50] |

The EKG reading during the CPR:

| ![][image51] |
| :---- |

The EKG reading while AED pads are not connected:

| ![][image52] |
| :---- |

Please note that heart rhythm EKG readings do not resemble the actual pulse that must be read separately. Sinus (normal) electrical activity causes the heart to pump as it should. Other (VT, VF) rhythms cause inappropriate heart functioning, therefore determining cardiac arrest. Please note that PEA rhythm resembles the normal rhythm while actually it is an asystole with fake electrical activity, hence CPR treatment.

The rhythm will deteriorate from VT to VF, PEA (starting from VT or VF) until it reaches Asystole with exception of a fatal amount of blood as it always leads directly to Asystole. VT and VF, can be treated with AED shock. PEA and Asystole can be treated only by CPR. Each successful AED shock/ CPR brings the rhythm up by one “level” (e.g. PEA → VF) . There is a random chance that a successful AED shock/ CPR will bring normal heart rate regardless of the rhythm (return of spontaneous circulation). Timer till death slows down by 50% while CPR is conducted.

If hardcore settings are selected, heart rhythm can go straight to non-shockable regardless of the blood volume. It can also deteriorate as a result of incorrect AED use.

If no AED is present, treat all cardiac arrest cases as asystole and treat them with CPR (as listed previously). Repeat until heart rate is restored.

---

## 🩺 AED Manual

{% stepper %}
{% step %}
### Preparation
Ensure nobody touches the patient (no CPR or BVM should be performed during analysis).
{% endstep %}

{% step %}
### Apply Pads
Click on the patient's chest and select **Attach AED pads** in the *Advanced Treatment* section.
{% endstep %}

{% step %}
### Analyze Rhythm
Select **Analyze Rhythm** in the *Examine Patient* section.
*   **“Shock Advised”**: The AED will charge automatically and give a sound notification when ready. It is then possible to perform a shock. *(Tip: Using Epinephrine/Amiodarone/Lidocaine beforehand is advised. Apply only one medication per shock).* The AED will disarm itself automatically if no shock is administered within a certain timeframe.
*   **“No Shock Advised”**: Perform CPR, administer Epinephrine (optional/not essential), and check the pulse every 2 minutes.
{% endstep %}

{% step %}
### Re-evaluate
Analyze the heart rhythm again after administering the shock or after 2 minutes of CPR.
{% endstep %}
{% endstepper %}

---

## 🩺 AED-X Manual

AED-X has all the options of regular AED and can be used accordingly. It is a more sophisticated tool though as it enables the following:

* Manual charging and disarming (Advanced Treatment section)  
* Vitals Monitor (accessed through Examine Patient section or attached separately through ACE interaction) which combines all options necessary for the AED usage and heart’s electrical activity view. SpO2 and PR can show `---` after severe blood loss, see [Circulatory Centralisation](03_circulatory_centralisation.md).

[image42]: ../../assets/image42.png
[image43]: ../../assets/image43.png
[image44]: ../../assets/image44.png
[image45]: ../../assets/image45.png
[image46]: ../../assets/image46.png
[image47]: ../../assets/image47.png
[image48]: ../../assets/image48.png
[image49]: ../../assets/image49.png
[image50]: ../../assets/image50.png
[image51]: ../../assets/image51.png
[image52]: ../../assets/image52.png
