> SIMULATED: fake model and 70 fake items from tests/. Shows the report FORMAT only; it is not a result.

# DEV run 20261202T123429-9e57c3: PARADOX

model fake (UNKNOWN) at http://fake; mask_time=False; code 1cac4db+dirty

model calls 210 (errors 0, retries after lost answer 0), model time 0 s

| condition | correct / n | accuracy (95% Wilson) | TP | FN | FP | TN | unparsed |
|---|---|---|---|---|---|---|---|
| none | 36 / 70 | 0.514 (0.400-0.628) | 6 | 34 | 0 | 30 | 0 |
| checklist | 36 / 70 | 0.514 (0.400-0.628) | 6 | 34 | 0 | 30 | 0 |
| tool | 70 / 70 | 1.000 (0.948-1.000) | 40 | 0 | 0 | 30 | 0 |
| year_rule | 55 / 70 | 0.786 (0.676-0.866) | 30 | 10 | 5 | 25 | 0 |

| category | n | none | checklist | tool | year_rule |
|---|---|---|---|---|---|
| ? | 70 | 36 | 36 | 70 | 55 |

| year | n | none | checklist | tool | year_rule |
|---|---|---|---|---|---|
| 2025 | 35 | 25 | 25 | 35 | 25 |
| 2026 | 35 | 11 | 11 | 35 | 30 |

| comparison | only tool right | only ref right | accuracy diff (95% CI) | exact McNemar p |
|---|---|---|---|---|
| tool vs checklist | 34 | 0 | +0.486 (+0.361, +0.600) | 0.0000 |
| tool vs year_rule | 15 | 0 | +0.214 (+0.119, +0.324) | 0.0001 |
| tool vs year_rule | 15 | 0 | +0.214 (+0.119, +0.324) | 0.0001 |
| tool vs none | 34 | 0 | +0.486 (+0.361, +0.600) | 0.0000 |

real reports (n=40): {'both_found': 6, 'only_tool': 34, 'only_checklist': 0, 'both_missed': 0}; recall diff +0.850 (95% CI +0.684, +0.929); p=0.0000

decision: candidate; strongest baseline year_rule; statistically better than the strongest baseline; recall: UNKNOWN: n=40 cannot reach -0.05; format {'schema_ok': 1.0, 'reference_integrity': 1.0, 'content_overlap': 1.0, 'grounded_mean': 0.0}

UNKNOWN: whether the tool's steps are semantically correct; whether any effect transfers to new data, other authors, future reports or other projects.
