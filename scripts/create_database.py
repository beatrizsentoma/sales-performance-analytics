from pathlib import Path
import sqlite3

import pandas as pd


BASE_DIR = Path(__file__).resolve().parent.parent

PROCESSED_DATA_DIR = BASE_DIR / "data" / "processed"
SQL_DIR = BASE_DIR / "sql"

INPUT_FILE = PROCESSED_DATA_DIR / "sales_clean.csv"
DATABASE_FILE = SQL_DIR / "sales_analysis.db"


def load_processed_data():
    sales_df = pd.read_csv(
        INPUT_FILE,
        parse_dates=[
            "order_date",
            "ship_date"
        ]
    )

    return sales_df


def create_database(sales_df):
    SQL_DIR.mkdir(
        parents=True,
        exist_ok=True
    )

    connection = sqlite3.connect(
        DATABASE_FILE
    )

    sales_df.to_sql(
        "sales",
        connection,
        if_exists="replace",
        index=False
    )

    connection.close()


def main():
    print("Creating SQL database...")

    sales_df = load_processed_data()

    create_database(sales_df)

    print(f"Rows imported: {len(sales_df):,}")
    print(f"Database created: {DATABASE_FILE}")
    print("Database creation completed successfully.")


if __name__ == "__main__":
    main()