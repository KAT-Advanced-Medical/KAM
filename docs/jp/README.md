# **KAT Advanced Medical — Documentation Index** {#preface}

---

Welcome to the documentation index for the KAT Advanced Medical (KAM) mod for Arma 3. 

KAT mod users are encouraged to delve into **add-on settings** that can be found in-game after the mod is installed. This applies to both new and returning players after every mod update. Adjust all settings according to your needs or learn about the settings that the host server is using. The mod is not meant to be used alongside ACE Pharmacy.

### **Before posting any bug reports:**
* Read this documentation.
* Check your client and server settings.
* Use the mod repair feature in the Arma 3 launcher to ensure the mod is updated.
* Try running the mod with only [CBA_A3](https://steamcommunity.com/sharedfiles/filedetails/?id=450814997) and [ACE3](https://steamcommunity.com/sharedfiles/filedetails/?id=463939057) enabled (required dependency mods) to isolate issues.

---

## 🩺 Accessing the Medical Menu
* Press **H** while looking at a player/AI to open the medical menu.
* While in a vehicle, access the passenger's medical menu via the ACE interaction menu under the *Passengers* category.
* Navigate the menu by selecting specific body parts and tabs on the upper-left of the screen.
* Verify you are treating the correct patient by checking the nickname in the center of the menu.
* *Note: Medical actions can also be undertaken via the ACE self/interaction menu (default: Windows Key), but the dedicated medical menu is recommended due to the complexity of the mod.*

---

## 🩹 ACE Core Medical Mechanics
* **Wound Types:** Derived from ACE. Avulsions and Velocity wounds are the most severe; Cut and Laceration wounds are less dangerous. Contusions cause no bleeding. Carrying a bleeding patient does not speed up bleeding.
* **Bandages:** Derived from ACE. Elastic bandages provide fast application speed but low durability; QuikClot provides the best endurance; Packing bandages offer a balanced solution for speed, wound coverage, and endurance.

---

# **Contents** {#contents}

Below is the directory of the local documentation guides for each module of the KAT Advanced Medical system:

### 🎒 Equipment & Items
*   [**Items Featured in the Mod**](Equipment/01_medical_items.md) — Reference list of all tools, autoinjectors, diagnostics, and surgical equipment added by the mod.

### 💨 Airways & Respiratory System
*   [**Airways Management & Lungs**](Respiratory/01_airways_and_lungs.md) — Airways status (Clear, Occluded, Obstructed), recovery position, and visual cyanosis estimation.
*   [**Breathing & Thorax Injuries**](Respiratory/02_breathing_injuries.md) — Pneumothorax, Tension Pneumothorax (TPTX), Hemothorax (HPTX), auscultation using the stethoscope, BVM usage, and chest inspection diagnostics.
*   [**Inhalation & Chemical Lung Injury**](Respiratory/03_inhalation_injury.md) — Non-penetrating lung damage from chemical agents and smoke: severity bands, the EtCO2/SpO2 signature that distinguishes it from chest trauma, oxygen as a bridge, and Dexamethasone treatment.

### ❤️ Cardiovascular System & Cardiac Arrest
*   [**Cardiac Arrest & H&T Conditions**](Cardiac/01_cardiac_arrest.md) — Reversible arrest causes (Hypovolemia, Hypoxia, Acidosis, Tension Pneumothorax, Tamponade).
*   [**Cardiac Arrest Treatment & AED Manual**](Cardiac/02_aed_manual.md) — Rhythms (VT, VF, PEA, Asystole), EKG monitor readings, CPR, and step-by-step AED/AED-X manual.
*   [**Circulatory Centralisation**](Cardiac/03_circulatory_centralisation.md) — Why pulse oximeters read too low or show no value after severe blood loss, and how to assess the patient without them.

### 🧪 Pharmacy & Renal System
*   [**Fluids & Blood Compatibility**](Pharmacy/03_fluids.md) — Detailed properties of Saline, Plasma, and Blood (volume, pH adjustments, clotting factors), blood group compatibility matrices, and blood poisoning/CWMP mechanics.
*   [**Kidney Function & Acidosis**](Pharmacy/01_kidneys.md) — Acidosis scale, Kidney states (Normal, Pressure, Fail), dialysis, and diagnostic breath profiles.
*   [**Coagulation & Clotting**](Pharmacy/02_coagulation.md) — Natural clotting factors regeneration, TXA and EACA clotting mechanisms, and the CoagSense diagnostic device.

### 🏥 Surgery & Trauma
*   [**Surgery & Fracture Care**](Surgery/01_introduction.md) — Handheld Ultrasound diagnostics, Pericardial Tap, REBOA catheter placement, Closed/Open reductions, and surgical anesthesia/sedation protocols (Lorazepam, Etomidate, Flumazenil).

### ☣️ Environmental Warfare
*   [**Chemical Warfare Guide**](Chemical/01_Info_and_QuickStart.md) — Guide to chemical agents, protection, symptoms, treatments, detection (M8, JCAD), and decontamination.

### 🎓 Training
*   [**Training Computer & Patient Spots**](Training/01_training_computer.md) — Placing the training computer and patient spots, spawning patients by severity, applying specific injuries, and the step-by-step guided training.

### 📊 Reference Appendices
*   [**Essential Values Reference**](Core/01_essential_values.md) — Standard, stable, and lethal vital ranges (HR, BP, SpO2), reorientation and arousal rates.
*   [**Appendix: Complete Aid Procedure**](Core/02_appendix_aid_procedure.md) — Example walkthrough of a complete patient resuscitation flow from triage to wake-up.
