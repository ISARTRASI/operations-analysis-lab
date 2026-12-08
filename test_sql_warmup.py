import csv
import sqlite3
import unittest
from pathlib import Path

CASE = Path(__file__).with_name("sql-warmup")


class FreightWarmup(unittest.TestCase):
    def setUp(self):
        self.db = sqlite3.connect(":memory:")
        self.addCleanup(self.db.close)
        self.db.executescript((CASE / "seed.sql").read_text())

    def check_query(self, name):
        cursor = self.db.execute((CASE / "solutions" / (name + ".sql")).read_text())
        actual = [[column[0] for column in cursor.description]]
        actual.extend([str(value) for value in row] for row in cursor)
        with (CASE / "expected" / (name + ".tsv")).open(newline="") as fixture:
            self.assertEqual(actual, list(csv.reader(fixture, delimiter="\t")))

    def test_open_vans_projection_and_order(self):
        self.check_query("01_open_vans")

    def test_quote_date_and_rate_boundaries(self):
        self.check_query("02_july_quotes")

    def test_top_three_and_stable_tie_break(self):
        self.check_query("03_premium_active")
