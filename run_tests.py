"""Run tests/data_quality.sql. Exit code 1 if any ERROR-level check fails."""
import os, re, sqlite3, sys
ROOT = os.path.dirname(os.path.abspath(__file__))
conn = sqlite3.connect(os.path.join(ROOT, "shopsphere.db"))
text = open(os.path.join(ROOT, "tests", "data_quality.sql"), encoding="utf-8").read()
fails = 0
for block in re.split(r"(?m)^(?=-- CHECK )", text):
    m = re.match(r"-- CHECK (ERROR|WARN) (\w+)", block)
    if not m:
        continue
    sev, name = m.groups()
    bad = conn.execute(block).fetchone()[0]
    status = "PASS" if bad == 0 else ("FAIL" if sev == "ERROR" else "WARN")
    fails += status == "FAIL"
    print(f"{status:<5}{sev:<6}{name:<36}{bad}")
print("\nAll error-level checks passed." if not fails else f"\n{fails} error-level check(s) failed.")
sys.exit(1 if fails else 0)
