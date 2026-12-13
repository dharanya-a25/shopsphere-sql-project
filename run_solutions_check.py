"""Sanity-check that every exercise solution executes."""
import os, re, sqlite3
ROOT = os.path.dirname(os.path.abspath(__file__))
conn = sqlite3.connect(os.path.join(ROOT, "shopsphere.db"))
text = open(os.path.join(ROOT, "exercises", "solutions.sql"), encoding="utf-8").read()
ok = 0
for b in re.split(r"(?m)^(?=-- S\d+)", text):
    m = re.match(r"-- (S\d+)", b)
    if not m: continue
    rows = conn.execute(b).fetchall(); ok += 1
    print(f"{m.group(1):<4} -> {len(rows)} row(s)")
print(f"{ok} solutions executed")
