from pathlib import Path
import re
import sqlite3
import unittest

ROOT = Path(__file__).resolve().parents[1]


class PokemonKantoSqliteTests(unittest.TestCase):
    def setUp(self):
        self.connection = sqlite3.connect(":memory:")
        self.connection.execute("PRAGMA foreign_keys = ON")
        self.connection.executescript((ROOT / "01_schema.sql").read_text(encoding="utf-8"))
        self.connection.executescript((ROOT / "02_donnees_demo.sql").read_text(encoding="utf-8"))

    def tearDown(self):
        self.connection.close()

    def test_schema_has_report_tables(self):
        actual = {row[0] for row in self.connection.execute(
            "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'"
        )}
        self.assertEqual(len(actual), 16)
        self.assertEqual(self.connection.execute("PRAGMA foreign_key_check").fetchall(), [])

    def test_demo_row_counts(self):
        expected = {
            "type_pokemon": 16, "ville": 11, "zone": 24, "objet": 8,
            "dresseur": 10, "badge": 8, "espece_pokemon": 8,
            "attaque_pokemon": 14, "pokemon_individu": 5, "etre": 10,
            "apprendre": 10, "posseder": 7, "gagner": 13,
            "apparition": 6, "etre_proche_de_": 10, "efficacite": 4,
        }
        # La table zone du rapport contient 24 entrées; les 16 tables sont vérifiées ci-dessus.
        for table, count in expected.items():
            self.assertEqual(self.connection.execute(f"SELECT COUNT(*) FROM {table}").fetchone()[0], count, table)

    def test_all_30_report_queries_execute(self):
        text = (ROOT / "03_requetes.sql").read_text(encoding="utf-8")
        queries = re.findall(r"(?m)^SELECT\b.*?;", text, flags=re.IGNORECASE)
        self.assertEqual(len(queries), 30)
        for number, query in enumerate(queries, start=1):
            with self.subTest(query=number):
                self.connection.execute(query).fetchall()


if __name__ == "__main__":
    unittest.main()
