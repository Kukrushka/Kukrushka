# 3 измерения: пустые треугольники в медицине (2000–2014 → 2017–2024)

Печать правил: 3a57c005b5fd828b02bbb94f76dd49f7c79c4e274bf248df8932adfed767fe87

Треугольников в выборке: 8000; из них пустых (≤ 2 статей вместе до 2015): 7340
Заполнились (≥ 5 статей в 2017–2024): 76 из 7340 (1.0%)

| оценка | AUC | точность в топ-10% | во сколько раз лучше случая |
|---|---|---|---|
| Hole в 3 измерениях | 0.653 | 19/734 | 2.50 |
| сила пар | 0.908 | 44/734 | 5.79 |
| популярность | 0.556 | 12/734 | 1.58 |
| случай | 0.500 | — | 1.00 |

H1 (топ-10% hole3 лучше случая): 19/734, p = 0.00012 → ПОДТВЕРЖДЕНО
H2 (главная, hole3 лучше популярности): разница AUC +0.097, 95% [+0.031, +0.162] → ПОДТВЕРЖДЕНО
H3 (сила пар лучше популярности): разница AUC +0.352, 95% [+0.296, +0.411] → ПОДТВЕРЖДЕНО
Доп. (hole3 против силы пар): разница AUC -0.255, 95% [-0.317, -0.198]

Топ-15 пустых треугольников по hole3 (сколько статей вместе в 2017–2024):
- Fetus + Nitric oxide synthase + Breast cancer: 2
- Cytotoxic T cell + Prostate cancer + Transcription factor: 1
- Peripheral blood mononuclear cell + Nitric oxide synthase + Hypoxia (environmental): 0
- Transcriptome + Monoclonal antibody + Transcription factor: 3
- Haematopoiesis + Innate immune system + Breast cancer: 1
- Peripheral blood mononuclear cell + Monoclonal antibody + Protein kinase A: 0
- Peripheral blood mononuclear cell + Transcriptome + Breast cancer: 10 ✓
- Cytotoxicity + Peripheral blood mononuclear cell + Fetus: 2
- Progenitor cell + Hypoxia (environmental) + Protein kinase A: 0
- Peripheral blood mononuclear cell + Viral load + Transcription factor: 2
- Transcriptome + Breast cancer + Protein kinase A: 12 ✓
- Innate immune system + Alkaline phosphatase + Fetus: 0
- microRNA + Nitric oxide synthase + Protein kinase A: 0
- Peripheral blood mononuclear cell + Breast cancer + Escherichia coli: 0
- Peripheral blood mononuclear cell + Alkaline phosphatase + Hypoxia (environmental): 0

Топ-10 пустых треугольников по силе пар (статей вместе в 2017–2024):
- Cytotoxic T cell + Prostate cancer + Transcription factor: 1
- Escherichia coli + Transcription factor + Cancer cell: 2
- CD8 + Carcinogenesis + Transcription factor: 17 ✓
- CD8 + Cervical cancer + Breast cancer: 5 ✓
- Haematopoiesis + Cytotoxic T cell + Carcinogenesis: 4
- AMPK + Breast cancer + Transcription factor: 6 ✓
- Fetus + Nitric oxide synthase + Breast cancer: 2
- DNA damage + Cytotoxic T cell + Monoclonal antibody: 1
- Glutathione + Carcinogenesis + Protein kinase A: 2
- Viral replication + Epitope + Escherichia coli: 1
