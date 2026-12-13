#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
python3 build_db.py
python3 run_tests.py
python3 run_queries.py | tail -1
python3 run_solutions_check.py | tail -1
