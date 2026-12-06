"""Шаг 2: предрегистрация — правила и список понятий фиксируются и запечатываются ДО скачивания данных."""
import json, hashlib, sys
N = int(sys.argv[1]) if len(sys.argv) > 1 else 300
JUNK = set("""Evidence-based practice|Animal husbandry|Food security|Diaphragm (acoustics)|Diffraction grating|Capacitance|Agar plate|Phases of clinical research|Image processing|Project commissioning|Waveform|Electrochemistry|Wireless network|Ex vivo|Severe acute respiratory syndrome coronavirus 2 (SARS-CoV-2)|Bureaucracy|Reproductive medicine|Univariate analysis|Progressive disease|Injury prevention|Plant community|Capacitor|Single-nucleotide polymorphism|Throughput|Data quality|Downregulation and upregulation|Evidence-based medicine|Health informatics|Chemical synthesis|Structure–activity relationship|Genetically modified mouse|Clinical endpoint|Phylogenetic tree|Sputtering|Battery (electricity)|Mesoporous material|Interpolation (computer graphics)|TUNEL assay|Rod|Coincidence|IC50|Silicon on insulator|Opposition (politics)|Colloidal gold|Suicide prevention|Gas chromatography–mass spectrometry|Beck Depression Inventory|Transfection|Construct validity|Public-key cryptography|Normalized Difference Vegetation Index|Democracy|Amplifier|Quartile|International health|Key distribution in wireless sensor networks|Drug development|Tandem mass spectrometry|PsycINFO|Parliament|Thin-film transistor|Cochrane Library|Linear range|Population health|Data extraction|Linear particle accelerator|Presidential system|Magnetic nanoparticles|Health equity|Ordinary differential equation|Genotyping|Population ageing|Human factors and ergonomics|Health services research|Locus (genetics)|Calibration curve|DPPH|Quality assurance|Confirmatory factor analysis|Stress–strain curve|Acute care|Family planning|Clinical pharmacy|Mechanism of action|Blot|Big Five personality traits|Sampling (signal processing)|Health professionals|Real-time polymerase chain reaction|Basal (medicine)|Instar|Quality of Life Research|Pharmacist|In situ hybridization|Potency|National Health and Nutrition Examination Survey|Legitimacy|Copolymer|Placebo|Suspension (topology)|Cumulative incidence|Wireless ad hoc network|Gram|Neuropsychology|Quality management|Genetic diversity|Intraclass correlation|MTT assay|Genetic association|Grassroots|Microarray analysis techniques|Explant culture|Scopus|Randomization|Genome|RNA|Exon|Ideology|Polymerization|Voting|Economic shortage|Western blot|Microsatellite|Case fatality rate|Gait analysis|Electrospray ionization|Health economics|Coronavirus|Mutation|Socioeconomic status|Plant virus|H&E stain|Deposition (geology)|Sinus (botany)|Tension (geology)|Health information|Validity|SNP|Ambulatory care|Field-effect transistor|Perforation|Occult|Immunostaining|Adhesive|Epitaxy|Fabrication|Anode|Sida|Cronbach's alpha|Pharmacovigilance|Gene expression profiling|Health psychology|Medicaid|Mental health care|Suppressor""".split("|"))
pool = json.load(open("data/shuffled_pool.json"))      # перемешан с зерном 2016 до любого взгляда на пары
V = [t for t in pool if t[1] not in JUNK][:N]
assert len(V) == N
prereg = {
  "вопрос": "Предсказывает ли поиск дыр (Свонсон ABC), какие пары медицинских понятий, почти не изучавшиеся вместе до 2015, станут изучаться вместе в 2017–2024? Лучше ли он, чем популярность?",
  "прошлое": "2000-2014", "разрыв": "2015-2016 (не используется)", "будущее": "2017-2024",
  "дыра": "пара встречалась вместе в <= 2 статьях за 2000-2014",
  "ребро_старого_графа": ">= 5 совместных статей за 2000-2014",
  "открытие": ">= 10 совместных статей за 2017-2024",
  "H1": "Hole (Адамик-Адар): точность в топ-10% дыр выше случайной, гипергеометрический p < 0.01",
  "H2_главная": "AUC(Hole) - AUC(популярность) > 0, 95% бутстрэп-интервал не включает 0",
  "H3": "Смесь рангов Hole+популярность (идея из пилота на 80 понятиях) лучше популярности по AUC, интервал не включает 0",
  "понятия": [t[0] + " " + t[1] for t in V],
}
s = json.dumps(prereg, ensure_ascii=False, sort_keys=True, indent=1)
open(f"data/prereg_{N}.json", "w").write(s)
print("ПЕЧАТЬ ПРЕДРЕГИСТРАЦИИ:", hashlib.sha256(s.encode()).hexdigest())
