"""Measure the shared B02 replay policy and verify one packet."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import tempfile
import time


BASELINE = "714eae251a0c8c0ec3b5c3f2e353ca1c483630ec"
ORDER = Path("FivePointMonotone/Solutions/Orders/B02")
COMPLETE = ORDER / "Complete"
LIB = Path(".lake/build/lib/lean")


def compile_module(source, output, timing):
    command = ["lake", "env", "lean"]
    if output is not None:
        output.parent.mkdir(parents=True, exist_ok=True)
        command += ["-o", str(output)]
    subprocess.run(["/usr/bin/time", "-f", "%e %M", "-o", str(timing), *command, str(source)], check=True)
    seconds, rss = timing.read_text().split()
    return {"wall_seconds": float(seconds), "max_rss_kib": int(rss)}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--packet", required=True, choices=[f"{i:02}" for i in range(1, 15)])
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    packet = args.packet
    shards = sorted(COMPLETE.glob(f"P{packet}G*.lean"))
    if len(shards) != 7:
        raise ValueError(f"Expected seven geometry modules for packet {packet}, got {len(shards)}")
    # Include the free geometry at the front in four packets. Rotate through the
    # other shards in the remaining jobs to sample ordinary and reinforced cases.
    sample = shards[0] if packet in {"01", "04", "09", "14"} else shards[1 + (int(packet) - 1) % 6]
    records = []
    comparisons = []
    with tempfile.TemporaryDirectory() as directory:
        temp = Path(directory)
        timing = temp / "timing"
        started = time.monotonic()
        for src in shards:
            target = LIB / src.with_suffix(".olean")
            if src == sample:
                original = subprocess.check_output(["git", "show", f"{BASELINE}:{src.as_posix()}"])
                candidate = src.read_bytes()
                try:
                    # Leave the last candidate's object in the project library.
                    # The original exports go to the separate scratch directory.
                    for round_number, kind in ((1, "original"), (1, "candidate"),
                                               (2, "candidate"), (2, "original")):
                        src.write_bytes(original if kind == "original" else candidate)
                        destination = temp / target.name if kind == "original" else target
                        rec = {"packet": packet, "module": src.stem, "variant": kind,
                               "round": round_number, **compile_module(src, destination, timing)}
                        print(json.dumps(rec), flush=True)
                        comparisons.append(rec)
                finally:
                    src.write_bytes(candidate)
                records.append(comparisons[2])
            else:
                print(f"Replaying {src}", flush=True)
                records.append({"module": src.stem, **compile_module(src, target, timing)})
        packet_source = COMPLETE / f"P{packet}.lean"
        records.append({"module": packet_source.stem,
                        **compile_module(packet_source, LIB / packet_source.with_suffix(".olean"), timing)})
        audit = temp / "PacketAudit.lean"
        audit.write_text(f"""
import FivePointMonotone.Solutions.Orders.B02.Complete.P{packet}
import FivePointMonotone.Verification.TaskAudit
open FivePointMonotone.OrderCertificate
def Expected : Prop := ThreeFactorPacket batch{packet}Witnesses
#audit_task FivePointMonotone.Solutions.Orders.B02.Complete.packet{packet} : Expected
#print axioms FivePointMonotone.Solutions.Orders.B02.Complete.packet{packet}
""", encoding="utf8")
        records.append({"module": "audit", **compile_module(audit, None, timing)})
        measurements = {"packet": packet, "sample": sample.stem,
                        "runner": os.environ.get("RUNNER_NAME"), "replay_and_comparison_wall_seconds": round(time.monotonic() - started, 2),
                        "candidate_replay": records, "same_runner_comparison": comparisons}
        args.out.write_text(json.dumps(measurements, indent=2) + "\n", encoding="utf8")


if __name__ == "__main__":
    main()
