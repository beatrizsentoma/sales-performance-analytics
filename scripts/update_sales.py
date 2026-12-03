from pathlib import Path

import numpy as np
import pandas as pd


BASE_DIR = Path(__file__).resolve().parent.parent

RAW_DATA_DIR = BASE_DIR / "data" / "raw"
PROCESSED_DATA_DIR = BASE_DIR / "data" / "processed"

OUTPUT_FILE = PROCESSED_DATA_DIR / "sales_clean.csv"


def find_csv_file():
    csv_files = list(RAW_DATA_DIR.glob("*.csv"))

    if not csv_files:
        raise FileNotFoundError(
            "No CSV files were found in the raw data directory."
        )

    return csv_files[0]


def load_data(file_path):
    try:
        sales_df = pd.read_csv(file_path)

    except UnicodeDecodeError:
        sales_df = pd.read_csv(
            file_path,
            encoding="latin1"
        )

    return sales_df


def clean_data(sales_df):
    clean_sales_df = sales_df.copy()

    clean_sales_df.columns = (
        clean_sales_df.columns
        .str.strip()
        .str.lower()
        .str.replace(" ", "_")
        .str.replace("-", "_")
    )

    if "postal_code" in clean_sales_df.columns:
        clean_sales_df = clean_sales_df.drop(
            columns=["postal_code"]
        )

    clean_sales_df["order_date"] = pd.to_datetime(
        clean_sales_df["order_date"]
    )

    clean_sales_df["ship_date"] = pd.to_datetime(
        clean_sales_df["ship_date"]
    )

    text_columns = [
        "ship_mode",
        "customer_name",
        "segment",
        "city",
        "state",
        "country",
        "market",
        "region",
        "category",
        "sub_category",
        "product_name",
        "order_priority"
    ]

    for column in text_columns:
        if column in clean_sales_df.columns:
            clean_sales_df[column] = (
                clean_sales_df[column]
                .astype(str)
                .str.strip()
            )

    return clean_sales_df


def create_features(clean_sales_df):
    clean_sales_df["order_year"] = (
        clean_sales_df["order_date"].dt.year
    )

    clean_sales_df["order_month"] = (
        clean_sales_df["order_date"].dt.month
    )

    clean_sales_df["order_month_name"] = (
        clean_sales_df["order_date"].dt.month_name()
    )

    clean_sales_df["order_year_month"] = (
        clean_sales_df["order_date"]
        .dt.to_period("M")
        .astype(str)
    )

    clean_sales_df["shipping_days"] = (
        clean_sales_df["ship_date"]
        - clean_sales_df["order_date"]
    ).dt.days

    clean_sales_df["profit_margin"] = np.where(
        clean_sales_df["sales"] != 0,
        clean_sales_df["profit"]
        / clean_sales_df["sales"],
        np.nan
    )

    clean_sales_df["profit_status"] = np.where(
        clean_sales_df["profit"] >= 0,
        "Profitable",
        "Loss"
    )

    return clean_sales_df


def validate_data(clean_sales_df):
    duplicate_rows = clean_sales_df.duplicated().sum()

    missing_values = (
        clean_sales_df
        .isna()
        .sum()
        .sum()
    )

    invalid_shipping_dates = (
        clean_sales_df["ship_date"]
        < clean_sales_df["order_date"]
    ).sum()

    print(f"Duplicate rows: {duplicate_rows}")
    print(f"Missing values: {missing_values}")
    print(
        f"Invalid shipping dates: "
        f"{invalid_shipping_dates}"
    )


def export_data(clean_sales_df):
    PROCESSED_DATA_DIR.mkdir(
        parents=True,
        exist_ok=True
    )

    clean_sales_df.to_csv(
        OUTPUT_FILE,
        index=False,
        date_format="%Y-%m-%d"
    )


def main():
    print("Starting sales data update...")

    input_file = find_csv_file()

    print(f"Input file: {input_file.name}")

    sales_df = load_data(input_file)

    print(f"Rows loaded: {len(sales_df):,}")

    clean_sales_df = clean_data(sales_df)

    clean_sales_df = create_features(
        clean_sales_df
    )

    validate_data(clean_sales_df)

    export_data(clean_sales_df)

    print(
        f"Rows exported: "
        f"{len(clean_sales_df):,}"
    )

    print(f"Output file: {OUTPUT_FILE}")

    print(
        "Sales data update completed successfully."
    )


if __name__ == "__main__":
    main()