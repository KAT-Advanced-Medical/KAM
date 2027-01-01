# **Visible Medical Equipment**

---

Medical equipment in use is shown on the patient's body, so you can see from a distance what has already been done. It is a visual aid only and does not change any treatment.

{% hint style="info" %}
Adapted from [KAT Visible Medical](https://steamcommunity.com/sharedfiles/filedetails/?id=3864459315) by AndrejStreicher (DoubleCrossSVK), licensed under APL-SA.
{% endhint %}

## 🩺 What Is Shown

*   **Airway and breathing:** Guedel Tube, King LT, BVM, oxygen tanks with their hose, chest seals
*   **Circulation:** tourniquets, IVs, fluid bags with their lines
*   **Monitoring:** pulse oximeter, AED and AED-X with pads, cuff and cables
*   **Wounds:** bandages on fully bandaged body parts, until the wounds are stitched

Small and thin items are only shown up close, at about half of the visible distance.

---

## 📊 Settings

Under **CBA Settings → KAT - ADV Medical: Visible Medical**. All of them are **client settings**: every player can choose, and a server or mission can overwrite the choice.

| Setting | Default | Range | What it does |
| :--- | :---: | :---: | :--- |
| Show medical equipment on patients | on | on/off | Master switch. Off removes all equipment from view |
| Show bandages | on | on/off | Bandages on fully bandaged body parts |
| Visible distance | 50 | 5–200 | Distance in meters up to which equipment is shown. Lower it to improve performance |
| Equipment on arms / legs / chest (*Uniform fit*) | 0 | -3–10 | Moves equipment away from the body in cm. Increase it for bulky uniforms, decrease it if equipment floats |
| Placement tuner (*Uniform fit*) | **off** | on/off | Adds an ACE interaction to adjust single items, see below |

### Forcing a setting for everybody
Tick *Overwrite Clients* for the setting in the server or mission tab, or add it to `cba_settings.sqf`. This example turns the equipment off for everybody:

```sqf
force kat_visible_enabled = false;
```

---

## 🩺 Placement Tuner

If equipment does not fit a uniform, vest or headgear, enable **Placement tuner** and use **Tune medical props** in the ACE interaction menu of a unit. Changes are saved in your profile and apply to everybody wearing the same gear, but only on your screen.

| Numpad key | Action |
| :---: | :--- |
| **4 / 6**, **2 / 8**, **3 / 9** | Move along X, Y, Z |
| **Shift** + move key | Rotate around that axis |
| **Ctrl** + move key | Fine steps |
| **+ / -** | Change the size |
| **0** | Next item |
| **/** | Reset the item |
| **5** | Export all changes to the clipboard |
| **.** | Save and exit |
