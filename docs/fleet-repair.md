# Fleet repair reconciliation

## Problem

Repair work enters a spreadsheet and is recorded in a maintenance system. Before posting it, the technical specialist needs to know whether the ticket is open, whether a row is repeated, and whether the recorded hours agree.

The operational rule used in this exercise is **quantity × hours per unit**. Two actions at four hours each represent eight person-hours. The example is independent of 1C and does not connect to a real system.

## Proposed handoff

1. A driver reports a fault; the technical specialist opens a repair ticket.
2. The mechanic records the work performed; the specialist checks the source rows against the ticket.
3. The review queue flags closed tickets, missing records, duplicates and hour mismatches. Flags prevent automatic posting; the specialist resolves exceptions.
4. Parts requests follow a separate document handoff to the warehouse. The warehouse employee executes the physical transfer.

| Acceptance criterion | Expected behavior |
| --- | --- |
| 2 units × 4 hours, register has 8 hours | No exception. |
| Same operation code appears twice under one ticket and technician | Flag both rows for review; do not silently merge. |
| Ticket closed, record missing, or hours disagree | Raise the relevant exception without changing the source. |

See [the SQL check](../sql/fleet_repair_checks.sql) and the fixture tests. No operational files, credentials or integration code are included.