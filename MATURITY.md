# Maturity of the automatic maintenance process

**Resumen en español:** Este archivo mide qué tan fiable es el mantenimiento automático del prompt.
Pasa a estado maduro solo cuando se cumplen todos los umbrales, y vuelve al estado inicial si alguno deja de cumplirse.

## Metrics

Automated checks update only the block below. Dates use ISO 8601 (YYYY-MM-DD).

<!-- metrics:start -->
```yaml
# Source: simulaciones. Cycle 1: 33 findings (24 auto-applied, 1 owner-ordered A9, 8 held, 0 rejected).
# Cycle 2 real runs: 27 findings (9 applied, 8 already in v3.6 duplicates, 10 held, 0 rejected).
# Owner review 2026-12-30 of the 18 held items: 14 applied by human review in v3.7, 4 rejected by human review (M11, M12, V7, VN-F06). Held now 0.
# Processed by formula = auto_fixes_applied + rejected + on_hold = 33 + 4 + 0 = 37; rejected+on_hold = 4/37 = 10.8%.
# scenarios_tested lists S1-S8 only; S9-S11 and the three real v3.5 runs also ran on 2026-12-30.
reports_received: 60
auto_fixes_applied: 33
fixes_reverted: 0
reports_rejected: 4
reports_on_hold: 0
clean_health_days_streak: 1
last_health_check_date: 2026-12-30
scenarios_tested: [S1, S2, S3, S4, S5, S6, S7, S8]
maturity_status: developing
mature_since: null
```
<!-- metrics:end -->

## Test scenarios

Only a scenario that ran successfully is added to scenarios_tested. Count each ID once.

| ID | Scenario |
|---|---|
| S1 | Long Backpacking in Southeast Asia |
| S2 | Express Business Trip to Europe |
| S3 | Family Cruise with Kids |
| S4 | Flight-Free Road Trip |
| S5 | Complex Visa (Schengen or US) |
| S6 | Mid-Trip Replanning |
| S7 | 6–8 Month South Asia Trip |
| S8 | Best Time of Year Query |

## Fixed thresholds

The system becomes mature when **all** of these hold:

- **Processed reports ≥ 30.** Processed reports = auto_fixes_applied + reports_rejected + reports_on_hold.
- **Rejected + on hold < 10% of processed reports.**
- **No reverted fixes in the last 14 days.** fixes_reverted counts all reverted fixes; use the commit history to check whether any reversion happened in the last 14 days.
- **clean_health_days_streak ≥ 7.**
- **scenarios_tested contains at least 5 of the 8 scenarios.**

## Rules

- Automated checks may edit only the YAML metrics block between the metrics markers. They must never edit the thresholds, scenarios or rules sections.
- When the status changes to mature, the hourly check behaves like the daily check (it acts only once a day), without waiting for January 13. Record the date in mature_since.
- If any threshold breaks later, for example because a fix is reverted or a health check fails, set maturity_status back to developing, set mature_since to null, and resume hourly checks. A failed health check also resets clean_health_days_streak to 0.
- Maturity never relaxes [GUARDRAILS.md](./GUARDRAILS.md). Only the owner may change the fixed thresholds or these rules.
