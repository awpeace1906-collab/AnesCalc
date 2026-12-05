# Local anesthetic maximum doses (AnesCalc v2.1)

Single-dose maximum = **min(mg/kg × actual body weight, absolute ceiling)**.
Bupivacaine is the exception: it uses the label's flat maximums with no mg/kg cap, and shows as not recommended under 12.
Amides only: infants under 6 months get both terms × 0.7.
Code: `LocalAnestheticLimits` in `AnesthesiaCalc/Models/CalculationEngine.swift`.
The values match the Kairos `la-max-dosing` kit, so the two apps agree.

## Dose picks (Andrew, Dec 5 2026)

| Question | Pick | What the code does |
|---|---|---|
| Weight basis | Actual weight | All maxes use actual weight. When BMI ≥30, a note shows lean body weight for reference only. |
| Bupivacaine | Follow the label as written | Flat 175 mg plain and 225 mg with epi at any adult weight, 400 mg/24 h, no mg/kg cap. Under 12 y the row shows "not recommended" instead of a dose. The 2.5 and 3 mg/kg textbook figures and El-Boghdadly's 2 mg/kg are not used. |
| Ropivacaine ceiling | 250 mg | Naropin label MRHD for nerve block. Both drug cards now say 250 mg. |
| Infants | Leading expert opinion | AAP/AAPD joint guideline (Coté 2019): amides 30% less under 6 months. El-Boghdadly's 15% under 4 months is not used. |

## Sources

| Agent | Plain: mg/kg · ceiling | With epi: mg/kg · ceiling | Source | Where sources disagree |
|---|---|---|---|---|
| Lidocaine | 4.5 · 300 mg | 7 · 500 mg | Xylocaine PI (Fresenius, rev 12/2022) | El-Boghdadly 2018: 5 mg/kg, 350 mg plain. Bier block: label ≤4 mg/kg. |
| Bupivacaine | flat 175 mg | flat 225 mg | Marcaine PI (Pfizer, rev 7/2023): 175 / 225 mg, 400 mg/24 h; not recommended under 12 y | Label has no mg/kg. Textbooks: 2.5 / 3 mg/kg. El-Boghdadly: 2 mg/kg. |
| Ropivacaine | 3 · 250 mg | — | Naropin PI: MRHD 250 mg nerve block; 770 mg/24 h | Label has no mg/kg. El-Boghdadly: 200 mg plain. Old AnesCalc cards said 225 and ~250 mg. Peds not established. |
| Mepivacaine | 5 · 400 mg | — | Polocaine PI: single adult dose ≤400 mg; 1000 mg/24 h; peds 5–6 mg/kg | Label: 7 mg/kg (550 mg) "not recommended". No US injectable mepivacaine with epi. |
| Chloroprocaine (ester) | 11 · 800 mg | 14 · 1000 mg | Nesacaine PI; peds ≤11 mg/kg | Old AnesCalc used 4.5 mg/kg (lidocaine's value). |
| Cocaine topical (ester) | 3 · 160 mg per procedure | — | Goprelto PI (2023); Numbrino PI | Old AnesCalc used 200 mg. Not evaluated ≤17 y. |
| Exparel | Infiltration ≤266 mg; interscalene, sciatic, adductor canal 133 mg; peds 6 to <17 y 4 mg/kg ≤266 mg | — | Exparel PI (rev 11/2023) | TAP is not in the label. Bupivacaine HCl:Exparel ≤1:2 by mg; ≥20 min after lidocaine; avoid other LAs for 96 h. |

Combined agents: toxicity is additive (de Jong & Bonin 1981). Keep the sum of each agent's fraction of its own max at 1 or less.

All max doses are expert consensus, not trial evidence (Rosenberg 2004, PMID 15635516, doi:10.1016/j.rapm.2004.08.003).

## Lipid emulsion 20% for LAST

ASRA LAST checklist 2020 (Neal 2021, PMID 33148630, doi:10.1136/rapm-2020-101986) and ASRA advisory 2017 (Neal 2018, PMID 29356773, doi:10.1097/AAP.0000000000000720):

- Over 70 kg: 100 mL bolus over 2–3 min, then 200–250 mL over 15–20 min.
- 70 kg or less: 1.5 mL/kg bolus over 2–3 min, then 0.25 mL/kg/min.
- Still unstable: repeat the bolus once or twice and double the infusion.
- Upper limit about 12 mL/kg. Continue at least 15 min after stability.

Old AnesCalc: bolus "over 1 min" on actual weight with no 70 kg switch, and "continue 30–60 min after ROSC".

Open: the advisory puts the under-70 kg infusion on ideal body weight, and Kairos's notes say lean weight. AnesCalc uses actual weight, matching the weight-basis pick.

## Before and after (selected)

| Case | Before | After |
|---|---|---|
| Lidocaine plain, 120 kg | 540 mg | 300 mg (capped) |
| Lidocaine with epi, 120 kg | 840 mg | 500 mg (capped) |
| Bupivacaine plain, 120 kg | 300 mg | 175 mg (label flat max) |
| Bupivacaine plain, 50 kg | 125 mg | 175 mg (label flat max) |
| Bupivacaine plain, 8 y, 25 kg | 62.5 mg | Not recommended under 12 (label) |
| Ropivacaine, 120 kg | 360 mg | 250 mg (capped) |
| Chloroprocaine plain, 70 kg | 315 mg | 770 mg |
| Cocaine topical, 70 kg | 200 mg cap | 160 mg cap |
| Ropivacaine, 5 kg, 3 months | 15 mg | 10.5 mg (infant −30%) |
| Lipid bolus, 100 kg | 150 mL | 100 mL |

## Not changed, flagged

- Topical airway lidocaine card says 4 mg/kg. DAS and the Kairos kit allow up to 9 mg/kg lean weight. 4 mg/kg is more conservative, so it stays.
- Tetracaine: no current US label was checked.
- Exparel card says "Do NOT add epinephrine". The label doesn't say this. Left as is.

## Other references

- Neal JM et al. ASRA LAST advisory. Reg Anesth Pain Med 2010;35:152-61. PMID 20216033. doi:10.1097/AAP.0b013e3181d22fcd
- Suresh S et al. ESRA/ASRA pediatric LA dosing. Reg Anesth Pain Med 2018;43:211-216. PMID 29319604. doi:10.1097/AAP.0000000000000702
- Coté CJ, Wilson S; AAP, AAPD. Pediatrics 2019;143(6):e20191000. PMID 31138666. doi:10.1542/peds.2019-1000
- El-Boghdadly K, Pawa A, Chin KJ. Local Reg Anesth 2018;11:35-44. PMID 30122981. doi:10.2147/LRA.S154512
