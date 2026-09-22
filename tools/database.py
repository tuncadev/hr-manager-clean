"""Create private runtime databases without shipping applicant records."""

from pathlib import Path
import sqlite3


def connect_database(db_path):
    """Open a database and create missing tables without changing existing rows."""
    Path(db_path).parent.mkdir(parents=True, exist_ok=True)
    connection = sqlite3.connect(db_path)
    try:
        schema = Path(__file__).with_name("database_schema.sql").read_text()
        connection.executescript(schema)
    except Exception:
        connection.close()
        raise
    return connection
