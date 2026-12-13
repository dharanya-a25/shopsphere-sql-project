"""Build shopsphere.db: schema -> synthetic data -> indexes/views/triggers."""
import os, sqlite3, sys, time
sys.path.insert(0, os.path.join(os.path.dirname(__file__), "data"))
import generate_data

ROOT = os.path.dirname(os.path.abspath(__file__))
DB = os.path.join(ROOT, "shopsphere.db")


def run_sql_file(conn, path):
    with open(path, encoding="utf-8") as f:
        conn.executescript(f.read())


def main():
    t0 = time.time()
    if os.path.exists(DB):
        os.remove(DB)
    conn = sqlite3.connect(DB)
    conn.execute("PRAGMA foreign_keys = ON")
    run_sql_file(conn, f"{ROOT}/schema/01_create_tables.sql")
    run_sql_file(conn, f"{ROOT}/schema/04_triggers.sql")   # triggers first so bulk load keeps inventory in sync
    generate_data.load(conn)
    run_sql_file(conn, f"{ROOT}/schema/02_indexes.sql")
    run_sql_file(conn, f"{ROOT}/schema/03_views.sql")
    conn.execute("ANALYZE")
    conn.commit()
    for t in ["customers","products","orders","order_items","payments","shipments","reviews",
              "inventory_movements","web_sessions","web_events","price_history"]:
        n = conn.execute(f"SELECT COUNT(*) FROM {t}").fetchone()[0]
        print(f"{t:<22}{n:>8,}")
    print(f"\nBuilt {DB} in {time.time()-t0:.1f}s")


if __name__ == "__main__":
    main()
