import csv
import os

import clickhouse_connect
import psycopg2

COLS = ["kode_wilayah", "nama_wilayah", "tahun", "ipm",
        "persen_miskin", "tpt", "rls"]


def seed_postgres(conn):
    with open("data/indikator.csv", encoding="utf-8-sig") as f:
        rows = [[r[c] for c in COLS] for r in csv.DictReader(f)]
    with conn, conn.cursor() as cur:
        ddl = ", ".join(f"{c} TEXT" for c in COLS)
        cur.execute(f"CREATE TABLE IF NOT EXISTS indikator ({ddl})")
        cur.execute("TRUNCATE indikator")
        marks = ", ".join(["%s"] * len(COLS))
        cur.executemany(f"INSERT INTO indikator VALUES ({marks})", rows)


def load_bronze(conn):
    with conn, conn.cursor() as cur:
        cur.execute(f"SELECT {', '.join(COLS)} FROM indikator")
        rows = [[v or "" for v in row] for row in cur.fetchall()]

    ch = clickhouse_connect.get_client(
        host="clickhouse",
        username=os.environ["CLICKHOUSE_USER"],
        password=os.environ["CLICKHOUSE_PASSWORD"],
    )
    ch.command("CREATE DATABASE IF NOT EXISTS bronze")
    ddl = ", ".join(f"{c} String" for c in COLS)
    ch.command(f"CREATE TABLE IF NOT EXISTS bronze.indikator ({ddl}) "
               "ENGINE = MergeTree ORDER BY tuple()")
    ch.command("TRUNCATE TABLE bronze.indikator")
    ch.insert("bronze.indikator", rows, column_names=COLS)
    print(f"{len(rows)} baris masuk ke bronze.indikator")


if __name__ == "__main__":
    pg = psycopg2.connect(
        host="postgres",
        dbname=os.environ["POSTGRES_DB"],
        user=os.environ["POSTGRES_USER"],
        password=os.environ["POSTGRES_PASSWORD"],
    )
    seed_postgres(pg)
    load_bronze(pg)
    pg.close()