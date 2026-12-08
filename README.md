# Operations Analysis Lab

A collection of SQLite exercises and tested data checks. Run the Python tests to verify the SQL against synthetic fixtures; no external database or credentials are required.

| Case | What it shows |
| --- | --- |
| [Fleet repair reconciliation](docs/fleet-repair.md) | Source-to-register checks for repair hours and duplicate work lines. |
| [Driver onboarding funnel](docs/driver-onboarding.md) | Comparing two intake models on mature cohorts without counting incomplete observation windows. |
| [Freight dispatch SQL warm-up](sql-warmup/) | Three standalone SQLite exercises with reference queries and checked results. |
| [MailBot prototype](docs/mailbot.md) | Case study of a Python email tool with Telegram controls; source not included. |

## Example result

The [onboarding query](sql/onboarding_funnel.sql) counts each applicant once, even when delivery events are duplicated. The [test fixture](test_cases.py) verifies that two eligible applicants with one qualifying first delivery return **50%**. Newer applications without a full 14-day observation window do not enter the denominator.

For a smaller example, start with the [SQL warm-up](sql-warmup/) and compare your results with the [expected output](sql-warmup/expected/).

## Run the checks

Requires Python 3.10+ and SQLite (included in Python).

    python3 -m unittest -v

Each SQL file can also be inspected on its own. The case-study fixtures live in [test_cases.py](test_cases.py), and the warm-up uses a [separate SQL fixture](sql-warmup/seed.sql). Everything runs in memory.
