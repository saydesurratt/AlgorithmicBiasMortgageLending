import os, sys
import csv
import sqlite3
import sqlalchemy
from sqlalchemy import create_engine
import pandas as pd

base_directory = os.path.dirname(os.path.abspath(__file__))
engine = create_engine("postgresql+psycopg2://saydesurratt:<PASSWORD>@localhost:5432/algorithmic_bias")

pd.read_csv("data/cleaned/cleaned_loan-train.csv").to_sql(
    "loan_train", engine, schema="loan", if_exists="replace", index=False
)
pd.read_csv("data/cleaned/cleaned_loan-test.csv").to_sql(
    "loan_test", engine, schema="loan", if_exists="replace", index=False
)

def create_tables(conn):
    conn.executescript("""
    CREATE TABLE IF NOT EXISTS loan_train (
        loan_id TEXT PRIMARY KEY,
        gender TEXT,
        married TEXT,
        dependents INTEGER,
        education TEXT,
        self_employed TEXT,
        applicantincome REAL,
        coapplicantincome REAL,
        loanamount REAL,
        loan_amount_term REAL,
        credit_history REAL,
        property_area TEXT,
        loan_status TEXT
    );
    CREATE TABLE IF NOT EXISTS loan_test (
        loan_id TEXT PRIMARY KEY,
        gender TEXT,
        married TEXT,
        dependents INTEGER,
        education TEXT,
        self_employed TEXT,
        applicantincome REAL,
        coapplicantincome REAL,
        loanamount REAL,
        loan_amount_term REAL,
        credit_history REAL,
        property_area TEXT
    );
    """)

def load_csv(conn, csv_path, table_name):
    full_path = os.path.join(base_directory, csv_path)
    with open(full_path, newline="") as f:
        reader = csv.DictReader(f)
        rows = [tuple(row.values()) for row in reader]
    cols = reader.fieldnames
    placeholders = ",".join("?" for _ in cols)
    conn.executemany(f"INSERT OR REPLACE INTO {table_name} VALUES ({placeholders})", rows)
    conn.commit()
    print(f"Loaded {len(rows)} rows into {table_name}")

if __name__ == "__main__":
    if len(sys.argv) != 2 or sys.argv[1] not in ("train", "test", "both"):
        print("Usage: loan_loader.py <train|test|both>")
        sys.exit(1)

    conn = sqlite3.connect("loans.db")
    create_tables(conn)

    choice = sys.argv[1]
    if choice in ("train", "both"):
        load_csv(conn, "data/cleaned/cleaned_loan-train.csv", "loan_train")
    if choice in ("test", "both"):
        load_csv(conn, "data/cleaned/cleaned_loan-test.csv", "loan_test")

    conn.close()

