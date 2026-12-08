# Driver onboarding funnel

## Problem and hypothesis

Two points where intake could stall were failed contact and incomplete documents. The proposed pilot compares dispatcher-led follow-up with the existing HR handoff by vehicle segment. Dispatchers can own follow-up for a segment while a checklist defines who approves roster entry.

## Measurement

- Observation unit: one applicant, grouped by source and vehicle segment.
- Denominator: applicants with a full 14-day window as of the reporting date.
- Numerator: those applicants with a first completed load from submission through day 14, inclusive.
- Review document completion separately to see where applicants stop. Compare like-for-like segments; if assignment is not randomized, do not claim a causal effect.
- Reconcile IDs across sources before using these figures; a first-load event must never be counted twice for one applicant.

The result is a hypothetical measurement plan, not actual conversion. The [SQL query](../sql/onboarding_funnel.sql) is exercised on synthetic data, including boundary and immature-cohort examples.