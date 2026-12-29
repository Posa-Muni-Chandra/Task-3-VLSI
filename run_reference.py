#!/usr/bin/env python3
import pandas as pd
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
df = pd.read_csv(ROOT / "data/practice-data-original.csv")

def model(reset, enable, input_a, input_b):
    values = [reset, enable, input_a, input_b]
    if any(pd.isna(v) for v in values):
        raise ValueError("Missing input: all four inputs are required.")
    if any(v not in (0, 1) for v in values):
        raise ValueError("Constraint violation: inputs must be binary (0 or 1).")
    return int((1-reset) and enable and input_a and input_b)

rows = []
for _, r in df.iterrows():
    observed = model(r.reset, r.enable, r.input_a, r.input_b)
    expected = int(r.expected_output)
    rows.append({**r.to_dict(), "observed_output": observed,
                 "pass_fail": "PASS" if observed == expected else "FAIL"})
pd.DataFrame(rows).to_csv(ROOT / "results/all-16-case-results.csv", index=False)

checks = []
for test_id, label, args, expected in [
    ("T01", "Normal input", (0,1,1,1), "1"),
    ("T02", "Missing input", (0,1,None,1), "Reject input"),
    ("T03", "Constraint violation", (0,1,2,1), "Reject input")
]:
    try:
        got = str(model(*args))
        status = "PASS" if got == expected else "FAIL"
    except ValueError as exc:
        got = "Rejected: " + str(exc)
        status = "PASS" if expected == "Reject input" else "FAIL"
    checks.append({"test_id":test_id, "test_case":label, "expected":expected,
                   "observed":got, "pass_fail":status})
pd.DataFrame(checks).to_csv(ROOT / "results/validation-results.csv", index=False)
print("Reference simulation:", sum(x["pass_fail"]=="PASS" for x in rows), "/", len(rows), "matched")
print("Validation cases:", sum(x["pass_fail"]=="PASS" for x in checks), "/", len(checks), "passed")
