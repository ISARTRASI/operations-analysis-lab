# Operations Analysis Lab

Business-analysis case studies and SQL practice based on problems encountered in fleet maintenance and US logistics. The schemas, records, IDs and outputs are fictional. The proposed controls and pilot metrics are not claims of deployments or business results.

| Case | What it shows |
| --- | --- |
| [Fleet repair reconciliation](docs/fleet-repair.md) | Source-to-register checks for repair hours and duplicate work lines. |
| [Driver onboarding funnel](docs/driver-onboarding.md) | Comparing two intake models on mature cohorts without counting incomplete observation windows. |
| [Freight dispatch SQL warm-up](sql-warmup/) | Three standalone SQLite exercises with reference queries and checked results. |
| [MailBot prototype](docs/mailbot.md) | Case study of a Python email tool with Telegram controls; source not included. |

## Run the checks

Requires Python 3.10+ and SQLite (included in Python).

    python3 -m unittest -v

Each SQL file can also be inspected on its own. The case-study fixtures live in [test_cases.py](test_cases.py), and the warm-up uses a [separate SQL fixture](sql-warmup/seed.sql). Everything runs in memory.
