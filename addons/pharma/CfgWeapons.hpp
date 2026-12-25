// Vial model: every drug label is a separate selection; show only the one for the item
#define VIAL_MODEL QPATHTOF(models\vial\vial.p3d)
#define VIAL_SELECTIONS {"label_ketamine", "label_EACA", "label_TXA", "label_Norepinephrine", "label_phenylephrine", "label_nitroglycerin", "label_amiodarone", "label_lidocaine", "label_epinephrine", "label_lorazepam", "label_fentanyl", "label_nalbuphine", "label_flumazenil", "label_etomidate"}
#define VIAL_ON QPATHTOF(models\vial\vial_ca.paa)
#define VIAL_OFF ""
#define VIAL_TEXTURES_KETAMINE {VIAL_ON, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF}
#define VIAL_TEXTURES_EACA {VIAL_OFF, VIAL_ON, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF}
#define VIAL_TEXTURES_TXA {VIAL_OFF, VIAL_OFF, VIAL_ON, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF}
#define VIAL_TEXTURES_NOREPINEPHRINE {VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_ON, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF}
#define VIAL_TEXTURES_PHENYLEPHRINE {VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_ON, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF}
#define VIAL_TEXTURES_NITROGLYCERIN {VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_ON, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF}
#define VIAL_TEXTURES_AMIODARONE {VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_ON, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF}
#define VIAL_TEXTURES_LIDOCAINE {VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_ON, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF}
#define VIAL_TEXTURES_EPINEPHRINE {VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_ON, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF}
#define VIAL_TEXTURES_LORAZEPAM{VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_ON, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF}
#define VIAL_TEXTURES_FENTANYL {VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_ON, VIAL_OFF, VIAL_OFF, VIAL_OFF}
#define VIAL_TEXTURES_NALBUPHINE {VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_ON, VIAL_OFF, VIAL_OFF}
#define VIAL_TEXTURES_FLUMAZENIL {VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_ON, VIAL_OFF}
#define VIAL_TEXTURES_ETOMIDATE {VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_ON}
// No calcium label on the vial model, so hide all of them
#define VIAL_TEXTURES_UNLABELED {VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF, VIAL_OFF}

class CfgWeapons {
    class ACE_ItemCore;
    class CBA_MiscItem_ItemInfo;

    class kat_IV_16: ACE_ItemCore {
        scope = 2;
        author = "fijik, Zer0Gamler";
        displayName = CSTRING(IV_16_Display);
        picture = QPATHTOF(ui\icon_IV_16.paa);
        model = QPATHTOF(models\iv\kat_iv.p3d);
        descriptionShort = CSTRING(IV_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.5;
        };
    };
    class kat_IO_FAST: ACE_ItemCore {
        scope = 2;
        author = "cam";
        displayName = CSTRING(IO_45_Display);
        picture = QPATHTOF(ui\icon_fast_io.paa);
        model = QPATHTOF(models\io\kat_io.p3d);
        descriptionShort = CSTRING(IO_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.5;
        };
    };
    class kat_naloxone: ACE_ItemCore {
        scope = 2;
        displayName = CSTRING(Naloxone_Box_Display);
        picture = QPATHTOF(ui\icon_Naloxone.paa);
        model = "\A3\Structures_F_EPA\Items\Medical\Painkillers_F.p3d";
        descriptionShort = CSTRING(Naloxone_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.5;
        };
    };
    class kat_EACA: ACE_ItemCore {
        scope = 2;
        author = "fijik, J3FF";
        displayName = CSTRING(EACA_Display);
        picture = QPATHTOF(ui\icon_TXA.paa);
        model = VIAL_MODEL;
        hiddenSelections[] = VIAL_SELECTIONS;
        hiddenSelectionsTextures[] = VIAL_TEXTURES_EACA;
        descriptionShort = CSTRING(EACA_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.2;
        };
    };
    class kat_TXA: ACE_ItemCore {
        scope = 2;
        author = "fijik, J3FF";
        displayName = CSTRING(TXA_Box_Display);
        picture = QPATHTOF(ui\icon_TXA.paa);
        model = VIAL_MODEL;
        hiddenSelections[] = VIAL_SELECTIONS;
        hiddenSelectionsTextures[] = VIAL_TEXTURES_TXA;
        descriptionShort = CSTRING(TXA_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.5;
        };
    };
    class kat_calcium: ACE_ItemCore {
        scope = 2;
        author = "Zsombi";
        displayName = CSTRING(Calcium_Display);
        picture = QPATHTOF(ui\icon_TXA.paa);
        model = VIAL_MODEL;
        hiddenSelections[] = VIAL_SELECTIONS;
        hiddenSelectionsTextures[] = VIAL_TEXTURES_UNLABELED;
        descriptionShort = CSTRING(Calcium_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.5;
        };
    };
    class kat_norepinephrine: ACE_ItemCore {
        scope = 2;
        author = "fijik, Archer, J3FF";
        displayName = CSTRING(Norep_Box_Display);
        picture = QPATHTOF(ui\norep.paa);
        model = VIAL_MODEL;
        hiddenSelections[] = VIAL_SELECTIONS;
        hiddenSelectionsTextures[] = VIAL_TEXTURES_NOREPINEPHRINE;
        descriptionShort = CSTRING(Norep_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.5;
        };
    };
    class kat_phenylephrine: ACE_ItemCore {
        scope = 2;
        author = "fijik, J3FF";
        displayName = CSTRING(Phenyl_Box_Display);
        picture = QPATHTOF(ui\phen.paa);
        model = VIAL_MODEL;
        hiddenSelections[] = VIAL_SELECTIONS;
        hiddenSelectionsTextures[] = VIAL_TEXTURES_PHENYLEPHRINE;
        descriptionShort = CSTRING(Phenyl_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.5;
        };
    };
    class kat_phenylephrineAuto: ACE_ItemCore {
        scope = 2;
        displayName = CSTRING(PhenylAuto_Box_Display);
        picture = QPATHTOF(ui\icon_PhenylephrineAuto.paa);
        model = "\A3\Structures_F_EPA\Items\Medical\Painkillers_F.p3d";
        descriptionShort = CSTRING(PhenylAuto_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.5;
        };
    };
    class kat_nitroglycerin: ACE_ItemCore {
        scope = 2;
        author = "fijik, J3FF";
        displayName = CSTRING(Nitro_Box_Display);
        picture = QPATHTOF(ui\nitro.paa);
        model = VIAL_MODEL;
        hiddenSelections[] = VIAL_SELECTIONS;
        hiddenSelectionsTextures[] = VIAL_TEXTURES_NITROGLYCERIN;
        descriptionShort = CSTRING(Nitro_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.5;
        };
    };
    class kat_amiodarone: ACE_ItemCore {
        scope = 2;
        author = "fijik, J3FF";
        displayName = CSTRING(Amiodarone_Box_Display);
        picture = QPATHTOF(ui\icon_Amiodarone.paa);
        model = VIAL_MODEL;
        hiddenSelections[] = VIAL_SELECTIONS;
        hiddenSelectionsTextures[] = VIAL_TEXTURES_AMIODARONE;
        descriptionShort = CSTRING(Amiodarone_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.5;
        };
    };
    class kat_lidocaine: ACE_ItemCore {
        scope = 2;
        author = "fijik, J3FF";
        displayName = CSTRING(Lidocaine_Box_Display);
        picture = QPATHTOF(ui\icon_Lidocaine.paa);
        model = VIAL_MODEL;
        hiddenSelections[] = VIAL_SELECTIONS;
        hiddenSelectionsTextures[] = VIAL_TEXTURES_LIDOCAINE;
        descriptionShort = CSTRING(Lidocaine_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.5;
        };
    };
    class kat_atropine: ACE_ItemCore {
        scope = 2;
        displayName = CSTRING(Atropine_Box_Display);
        picture = QPATHTOF(ui\icon_Atropine.paa);
        model = QACEPATHTOF(medical_treatment,data\atropine.p3d);
        descriptionShort = CSTRING(Atropine_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.5;
        };
    };
    class kat_dexamethasone: ACE_ItemCore {
        scope = 2;
        displayName = CSTRING(Dexamethasone_Box_Display);
        picture = QPATHTOF(ui\icon_Atropine.paa);
        model = QACEPATHTOF(medical_treatment,data\atropine.p3d);
        descriptionShort = CSTRING(Dexamethasone_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.5;
        };
    };
    class kat_atnaa: ACE_ItemCore {
        scope = 2;
        displayName = "$STR_KAT_Chemical_atnaaItem";
        picture = QPATHTOF(ui\icon_Atropine.paa);
        model = QACEPATHTOF(medical_treatment,data\atropine.p3d);
        descriptionShort = "$STR_KAT_Chemical_atnaaItem_desc";
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.5;
        };
    };
    class kat_ketamine: ACE_ItemCore {
        scope = 2;
        author = "fijik, J3FF";
        displayName = CSTRING(Ketamine_Box_Display);
        picture = QPATHTOF(ui\icon_Ketamine.paa);
        model = VIAL_MODEL;
        hiddenSelections[] = VIAL_SELECTIONS;
        hiddenSelectionsTextures[] = VIAL_TEXTURES_KETAMINE;
        descriptionShort = CSTRING(Ketamine_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.5;
        };
    };
    class kat_fentanyl: ACE_ItemCore {
        scope = 2;
        author = "fijik, J3FF";
        displayName = CSTRING(Fentanyl_Box_Display);
        picture = QPATHTOF(ui\icon_Fentanyl.paa);
        model = VIAL_MODEL;
        hiddenSelections[] = VIAL_SELECTIONS;
        hiddenSelectionsTextures[] = VIAL_TEXTURES_FENTANYL;
        descriptionShort = CSTRING(Fentanyl_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.5;
        };
    };
    class kat_nalbuphine: ACE_ItemCore {
        scope = 2;
        author = "fijik, J3FF";
        displayName = CSTRING(Nalbuphine_Box_Display);
        picture = QPATHTOF(ui\icon_Nalbuphine.paa);
        model = VIAL_MODEL;
        hiddenSelections[] = VIAL_SELECTIONS;
        hiddenSelectionsTextures[] = VIAL_TEXTURES_NALBUPHINE;
        descriptionShort = CSTRING(Nalbuphine_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.5;
        };
    };
    class kat_lorazepam: ACE_ItemCore {
        scope = 2;
        author = "fijik, J3FF";
        displayName = CSTRING(Lorazepam_displayName);
        picture = QPATHTOF(ui\icon_lorazepam.paa);
        model = VIAL_MODEL;
        hiddenSelections[] = VIAL_SELECTIONS;
        hiddenSelectionsTextures[] = VIAL_TEXTURES_LORAZEPAM;
        descriptionShort = CSTRING(Lorazepam_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.2;
        };
    };
    class kat_flumazenil: ACE_ItemCore {
        scope = 2;
        author = "fijik, J3FF";
        displayName = CSTRING(Flumazenil_displayName);
        picture = QPATHTOF(ui\icon_flumazenil.paa);
        model = VIAL_MODEL;
        hiddenSelections[] = VIAL_SELECTIONS;
        hiddenSelectionsTextures[] = VIAL_TEXTURES_FLUMAZENIL;
        descriptionShort = CSTRING(Flumazenil_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.2;
        };
    };
    class kat_etomidate: ACE_ItemCore {
        scope = 2;
        author = "fijik, J3FF";
        displayName = CSTRING(Etomidate_displayName);
        picture = QPATHTOF(ui\icon_etomidate.paa);
        model = VIAL_MODEL;
        hiddenSelections[] = VIAL_SELECTIONS;
        hiddenSelectionsTextures[] = VIAL_TEXTURES_ETOMIDATE;
        descriptionShort = CSTRING(Etomidate_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.2;
        };
    };
    class kat_epinephrineIV: ACE_ItemCore {
        scope = 2;
        author = "fijik, J3FF";
        displayName = CSTRING(EpinephrineIV_displayName);
        picture = QPATHTOF(ui\icon_EpinephrineIV.paa);
        model = VIAL_MODEL;
        hiddenSelections[] = VIAL_SELECTIONS;
        hiddenSelectionsTextures[] = VIAL_TEXTURES_EPINEPHRINE;
        descriptionShort = CSTRING(EpinephrineIV_DescShort);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 0.2;
        };
    };
    class kat_coag_sense: ACE_ItemCore {
        scope = 2;
        author = "Miss Heda";
        displayName = CSTRING(Coag_Sense_Display);
        picture = QPATHTOF(ui\icon_Coag_Sense.paa);
        descriptionShort = CSTRING(Coag_Sense_Display_DESC);
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 1;
        };
    };
};
