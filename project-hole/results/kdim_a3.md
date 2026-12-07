# ИИ: пустые треугольники 2000–2014 → 2017–2024

Печать правил: f026b49c1ad279a29a4b90d3fb8952af269684431d9c6ac1d941502bb52e8be2 (в прогнозе: f026b49c1ad279a29a4b90d3fb8952af269684431d9c6ac1d941502bb52e8be2)  
Печать прогноза: 942f7c5b00d518fa9dfb73111fd0050369efac5ee893566aa1fac167be724659

Фигур в выборке: 8000; пустых: 6274; заполнились (≥ 5 статей в 2017-2024): 161 (2.6%)

| оценка | AUC | попаданий в топ-10% | во сколько раз лучше случая |
|---|---|---|---|
| сила пар | 0.726 | 53/627 | 3.29 |
| Hole в k измерениях (общие соседи) | 0.554 | 29/627 | 1.80 |
| популярность | 0.413 | 14/627 | 0.87 |
| случай | 0.500 | — | 1.00 |

H1 (топ-10% по силе пар лучше случая): 53/627, p = 5.5e-16 → ПОДТВЕРЖДЕНО
H2 (главная, сила пар лучше популярности): разница AUC +0.313, 95% [+0.275, +0.352] → ПОДТВЕРЖДЕНО
H3 (Hole лучше популярности): разница AUC +0.141, 95% [+0.100, +0.183] → ПОДТВЕРЖДЕНО
Доп. (Hole против силы пар): разница AUC -0.172, 95% [-0.218, -0.127]

Топ-15 прогноза по силе пар (статей вместе в 2017-2024):
- Recurrent neural network + Exponential stability + Fuzzy control system: 1
- Watermark + Video tracking + Histogram: 0
- Thresholding + Video tracking + Scale-space segmentation: 0
- Image registration + Thresholding + Wavelet transform: 1
- Image compression + Video tracking + Stationary wavelet transform: 1
- Image segmentation + Facial recognition system + Image fusion: 0
- Image registration + Facial recognition system + Histogram: 2
- Tracking error + Fuzzy control system + Servo control: 0
- Image segmentation + Image registration + Facial recognition system: 0
- Image compression + Fuzzy control system + Wavelet transform: 1
- Image compression + Video tracking + Object detection: 6 ✓
- Image segmentation + Video tracking + Contextual image classification: 5 ✓
- Linearization + Extended Kalman filter + Sliding mode control: 1
- Color image + Thresholding + Discrete wavelet transform: 3
- Digital watermarking + Facial recognition system + Histogram: 1
