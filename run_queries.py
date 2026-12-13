"""Run every queries/*.sql file against shopsphere.db and write a Markdown report.
Usage: python run_queries.py [--rows N]     (default: show first 8 rows per query)"""
import glob, os, re, sqlite3, sys

ROOT = os.path.dirname(os.path.abspath(__file__))
ROWS = int(sys.argv[sys.argv.index("--rows") + 1]) if "--rows" in sys.argv else 8


def split_queries(text):
    """Yield (label, sql) blocks; a block starts at a '-- Qx.y' comment."""
    blocks = re.split(r"(?m)^(?=-- Q\d+\.\d+)", text)
    for b in blocks:
        m = re.match(r"-- (Q\d+\.\d+)\s*(.*)", b)
        if m and b.strip():
            yield f"{m.group(1)} {m.group(2)}".strip(), b


def main():
    conn = sqlite3.connect(os.path.join(ROOT, "shopsphere.db"))
    out, failures, total = ["# ShopSphere query report\n"], 0, 0
    for path in sorted(glob.glob(os.path.join(ROOT, "queries", "*.sql"))):
        out.append(f"\n## {os.path.basename(path)}\n")
        for label, sql in split_queries(open(path, encoding="utf-8").read()):
            total += 1
            try:
                cur = conn.execute(sql)
                cols = [d[0] for d in cur.description]
                rows = cur.fetchall()
                out.append(f"### {label}  \n_{len(rows)} row(s)_\n")
                if rows:
                    out.append("| " + " | ".join(cols) + " |")
                    out.append("|" + "---|" * len(cols))
                    for r in rows[:ROWS]:
                        out.append("| " + " | ".join("" if v is None else str(v) for v in r) + " |")
                    out.append("")
                print(f"OK   {label} ({len(rows)} rows)")
            except Exception as e:
                failures += 1
                out.append(f"### {label}\n**ERROR:** {e}\n")
                print(f"FAIL {label}: {e}")
    with open(os.path.join(ROOT, "reports", "query_report.md"), "w", encoding="utf-8") as f:
        f.write("\n".join(out))
    print(f"\n{total - failures}/{total} queries succeeded -> reports/query_report.md")
    sys.exit(1 if failures else 0)


if __name__ == "__main__":
    main()
