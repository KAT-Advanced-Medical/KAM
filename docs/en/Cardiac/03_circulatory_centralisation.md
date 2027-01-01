# **Circulatory Centralisation**

---

When a casualty loses a lot of blood, the body keeps the rest for the vital organs and cuts the blood flow to arms and legs. A pulse oximeter on a finger then has little to measure, and its readings become unreliable or disappear.

{% hint style="danger" %}
**No reading does not mean no pulse.** `---` on the pulse oximeter means that the device has no signal. Check the pulse by hand before you start CPR.
{% endhint %}

---

## 🩺 What You See

| Reading | Meaning |
| :--- | :--- |
| **Normal value** | Enough blood flow in the finger, the value can be trusted |
| **SpO2 lower than expected** | The reading can be 3 to 15 points too low. The pulse rate is still correct |
| **`---`** | No signal. Neither SpO2 nor pulse rate are available |
| **0** | A tourniquet on that limb, or no pulse |

*   Problems start at **20% blood loss** and become more likely up to **40%**, where about four out of five readings fail.
*   The more blood is lost, the more often the signal disappears instead of only being wrong.
*   The reading can change every 10 seconds, so a second look may help.

### Affected devices
*   **Pulse Oximeter**
*   **AED-X Vitals Monitor:** SpO2, and the pulse rate (PR) while no pads are attached

The heart rate (HR) from attached **AED pads**, the blood pressure and EtCO2 are not affected.

---

## 🩺 What To Do

1.  **Check the pulse** by hand, or attach AED pads to read the heart rate.
2.  **Stop the bleeding.**
3.  **Give fluids.** Once blood loss is back below the threshold, readings return after about 30 seconds.
4.  Until then, judge oxygenation by **cyanosis**, see [Airways Management & Lungs](../Respiratory/01_airways_and_lungs.md).

---

## 📊 Settings

Under **CBA Settings → KAT - ADV Medical: Circulation → Circulatory Centralisation**.

| Setting | Default | Range | What it does |
| :--- | :---: | :---: | :--- |
| Enable circulatory centralisation | on | on/off | Master switch |
| Blood loss threshold | 20 | 5–60 | Blood loss in percent at which readings start to fail |
| Probability of failed readings | 80 | 0–100 | Chance in percent that a reading is wrong or missing |
| Scale probability with blood loss | on | on/off | The probability rises from zero at the threshold to the value above at critical blood loss. Off always uses the full value |
| Critical blood loss | 40 | 10–70 | Blood loss in percent at which the effect is strongest |
| Probability of losing the signal | 100 | 0–100 | Chance in percent that a failed reading at critical blood loss shows `---` instead of a wrong value. Lower with less blood loss |
| Largest error of unreliable readings | 15 | 3–50 | Most percentage points that SpO2 can read too low |
| Time between changes of the reading | 10 | 1–120 | Seconds after which a reading can fail or work again |
| Recovery time | 30 | 0–300 | Seconds until readings return once blood loss is below the threshold. **0 is immediate** |
