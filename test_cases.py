import sqlite3
import unittest
from pathlib import Path

SQL_DIR = Path(__file__).with_name("sql")


class CaseStudies(unittest.TestCase):
    def setUp(self):
        self.db = sqlite3.connect(":memory:")
        self.addCleanup(self.db.close)

    def test_repairs_flag_each_issue_without_flagging_valid_hours(self):
        self.db.executescript("""
        CREATE TABLE tickets(ticket_id TEXT PRIMARY KEY, status TEXT);
        CREATE TABLE work_lines(work_id TEXT PRIMARY KEY, ticket_id TEXT, technician_id TEXT,
                                work_code TEXT, quantity INTEGER, hours_per_unit REAL, posted_hours REAL);
        INSERT INTO tickets VALUES ('T1', 'open'), ('T2', 'closed');
        INSERT INTO work_lines VALUES
          ('W1','T1','TECH1','A',2,4,8),
          ('W2','T1','TECH1','B',1,3,2),
          ('W3','T2','TECH1','B',1,1,NULL),
          ('W4','T1','TECH2','C',1,2,2),
          ('W5','T1','TECH2','C',1,2,2);
        """)
        got = self.db.execute((SQL_DIR / "fleet_repair_checks.sql").read_text()).fetchall()
        self.assertEqual(got, [
            ("W2", "hours_mismatch"), ("W3", "closed_ticket"), ("W3", "missing_record"),
            ("W4", "duplicate_work"), ("W5", "duplicate_work")
        ])

    def test_funnel_keeps_day_14_excludes_young_and_deduplicates_loads(self):
        self.db.executescript("""
        CREATE TABLE applicants(applicant_id TEXT PRIMARY KEY, source TEXT,
                                vehicle_segment TEXT, submitted_on TEXT);
        CREATE TABLE loads(applicant_id TEXT, event_on TEXT, status TEXT);
        INSERT INTO applicants VALUES
          ('A1','dispatcher','van','2030-01-01'), ('A2','dispatcher','van','2030-01-01'),
          ('A3','dispatcher','van','2030-01-09'), ('A4','hr','box','2030-01-01');
        INSERT INTO loads VALUES
          ('A1','2030-01-15','delivered'), ('A1','2030-01-15','delivered'),
          ('A2','2030-01-16','delivered'), ('A3','2030-01-11','delivered'),
          ('A4','2030-01-08','cancelled');
        """)
        sql = (SQL_DIR / "onboarding_funnel.sql").read_text()
        got = self.db.execute(sql, {"as_of": "2030-01-20"}).fetchall()
        self.assertEqual(got, [("dispatcher", "van", 2, 1, 50.0), ("hr", "box", 1, 0, 0.0)])


if __name__ == "__main__":
    unittest.main()
