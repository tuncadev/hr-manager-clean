import tempfile
import unittest
from pathlib import Path

from tools.database import connect_database
from tools.error_logger import ErrorLogger


class DatabaseInitializationTests(unittest.TestCase):
    def test_fresh_database_has_empty_application_tables(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "nested" / "app.sqlite"
            connection = connect_database(path)
            try:
                tables = {row[0] for row in connection.execute(
                    "SELECT name FROM sqlite_master WHERE type='table'"
                )}
                self.assertEqual(tables, {
                    "applicants", "vacancies", "resumes", "first_analysis",
                    "questions", "questions_answers", "final_report",
                    "chief_report", "error_logs",
                })
                for table in tables:
                    self.assertEqual(connection.execute(
                        f'SELECT COUNT(*) FROM "{table}"'
                    ).fetchone()[0], 0)
            finally:
                connection.close()

    def test_reopening_preserves_existing_records(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "app.sqlite"
            connection = connect_database(path)
            connection.execute(
                "INSERT INTO applicants (applicant_key, name, email) VALUES (?, ?, ?)",
                ("synthetic-test", "Test Applicant", "test@example.invalid"),
            )
            connection.commit()
            connection.close()
            connection = connect_database(path)
            try:
                self.assertEqual(connection.execute(
                    "SELECT name FROM applicants WHERE applicant_key = ?",
                    ("synthetic-test",),
                ).fetchone(), ("Test Applicant",))
            finally:
                connection.close()

    def test_error_logger_can_initialize_before_applicant_connection(self):
        with tempfile.TemporaryDirectory() as directory:
            logger = ErrorLogger(db_folder=str(Path(directory) / "nested"))
            logger.log_error(None, "192.0.2.1", "test", None, "test",
                             "SyntheticError", "Synthetic test", "test.py", 1)
            connection = connect_database(logger.db_path)
            try:
                self.assertEqual(connection.execute(
                    "SELECT COUNT(*) FROM error_logs"
                ).fetchone()[0], 1)
            finally:
                connection.close()


if __name__ == "__main__":
    unittest.main()
