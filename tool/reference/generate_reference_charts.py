#!/usr/bin/env python3
"""Generates expected values for test/astro/reference_charts_test.dart.

The values come from `swetest`, the reference command-line program of the
Swiss Ephemeris (the same program behind astro.com's "Swiss Ephemeris test
page"), compiled from the C sources bundled in the `sweph` package by
tool/build_sweph_host.sh. Local birth times are converted to UTC with Python's
zoneinfo (system IANA database), independently of the Dart `timezone`
package, so the test also cross-checks historical offsets.

Settings: Lahiri ayanamsa (-sid1), mean node, Placidus call for the
ascendant (the ascendant does not depend on the house system).

Usage: python3 tool/reference/generate_reference_charts.py
"""
import os
import subprocess
from datetime import datetime
from zoneinfo import ZoneInfo

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SWETEST = os.path.join(ROOT, "build", "host", "swetest")
EPHE = os.path.join(ROOT, "assets", "ephe")

# label, place, lat, lon, zone, local y m d h mi s
CHARTS = [
    ("Chennai 1950 morning", "Chennai", 13.0878, 80.2785, "Asia/Kolkata", 1950, 1, 15, 6, 30, 0),
    ("Madurai 1975 near midnight", "Madurai", 9.9252, 78.1198, "Asia/Kolkata", 1975, 8, 20, 23, 55, 0),
    ("Coimbatore 1943 war time (+06:30)", "Coimbatore", 11.0168, 76.9558, "Asia/Kolkata", 1943, 3, 10, 10, 0, 0),
    ("London 1985 summer time", "London", 51.5074, -0.1278, "Europe/London", 1985, 7, 4, 14, 20, 0),
    ("New York 1969 EDT", "New York", 40.7128, -74.006, "America/New_York", 1969, 7, 20, 20, 17, 0),
    ("Sydney 1992 AEDT (southern)", "Sydney", -33.8688, 151.2093, "Australia/Sydney", 1992, 12, 1, 8, 0, 0),
    ("Singapore 2001", "Singapore", 1.3521, 103.8198, "Asia/Singapore", 2001, 3, 21, 12, 0, 0),
    ("Johannesburg 1964 (southern)", "Johannesburg", -26.2041, 28.0473, "Africa/Johannesburg", 1964, 5, 5, 5, 45, 0),
    ("Colombo 2010", "Colombo", 6.9271, 79.8612, "Asia/Colombo", 2010, 10, 10, 10, 10, 0),
    ("Kolkata 2023 just after midnight", "Kolkata", 22.5726, 88.3639, "Asia/Kolkata", 2023, 11, 12, 0, 5, 0),
    ("Buenos Aires 1988 (south-west)", "Buenos Aires", -34.6037, -58.3816, "America/Argentina/Buenos_Aires", 1988, 2, 29, 18, 40, 0),
    ("Trichy 1999 nakshatra boundary", "Tiruchirappalli", 10.7905, 78.7047, "Asia/Kolkata", 1999, 4, 13, None, None, None),
]

NAMES = {"Sun": "sun", "Moon": "moon", "Mercury": "mercury", "Venus": "venus",
         "Mars": "mars", "Jupiter": "jupiter", "Saturn": "saturn", "mean Node": "rahu"}
YEARS = {"ketu": 7, "venus": 20, "sun": 6, "moon": 10, "mars": 7, "rahu": 18,
         "jupiter": 16, "saturn": 19, "mercury": 17}
ORDER = ["ketu", "venus", "sun", "moon", "mars", "rahu", "jupiter", "saturn", "mercury"]
ARC = 360 / 27


def swetest(utc, lat, lon):
    hours = utc.strftime("%H:%M:%S")
    out = subprocess.run([
        SWETEST, f"-b{utc.day}.{utc.month}.{utc.year}", f"-ut{hours}", "-sid1",
        "-p0123456m", "-fPls", f"-house{lon},{lat},P", "-head", "-eswe", f"-edir{EPHE}",
    ], capture_output=True, text=True, check=True).stdout
    res = {}
    for line in out.splitlines():
        name = line[:16].strip()
        parts = line[16:].split()
        if name in NAMES:
            res[NAMES[name]] = (float(parts[0]), float(parts[1]))
        elif name == "Ascendant":
            res["asc"] = float(parts[0])
    res["ketu"] = ((res["rahu"][0] + 180) % 360, res["rahu"][1])
    return res


def moon_at(utc):
    return swetest(utc, 0, 0)["moon"][0]


def find_boundary():
    """Picks an instant on 1999-04-13 (IST) where the Moon is 0.02° past a
    nakshatra boundary."""
    from datetime import timedelta
    z = ZoneInfo("Asia/Kolkata")
    t = datetime(1999, 4, 13, 0, 0, tzinfo=z).astimezone(ZoneInfo("UTC"))
    lo = t
    start = int(moon_at(lo) // ARC)
    hi = lo + timedelta(hours=1)
    while int(moon_at(hi) // ARC) == start:
        lo, hi = hi, hi + timedelta(hours=1)
    while (hi - lo).total_seconds() > 1:
        mid = lo + (hi - lo) / 2
        if int(moon_at(mid) // ARC) == start:
            lo = mid
        else:
            hi = mid
    # ~0.02° of Moon motion ≈ 2.3 minutes; round to whole minutes after.
    b = (hi + timedelta(minutes=3)).astimezone(z).replace(second=0, microsecond=0)
    return b


def main():
    rows = []
    for c in CHARTS:
        label, place, lat, lon, zone, y, mo, d, h, mi, s = c
        if h is None:
            local = find_boundary()
            y, mo, d, h, mi, s = local.year, local.month, local.day, local.hour, local.minute, 0
        local = datetime(y, mo, d, h, mi, s, tzinfo=ZoneInfo(zone))
        utc = local.astimezone(ZoneInfo("UTC"))
        offset = int(local.utcoffset().total_seconds() // 60)
        v = swetest(utc, lat, lon)
        moon = v["moon"][0]
        nak = int(moon // ARC)
        pad = int((moon % ARC) // (ARC / 4)) + 1
        lord = ORDER[nak % 9]
        balance_years = (ARC - moon % ARC) / ARC * YEARS[lord]
        balance_days = balance_years * 365.25
        rows.append((label, place, lat, lon, zone, y, mo, d, h, mi, s, utc, offset, v,
                     int(v["asc"] // 30), nak, pad, lord, balance_days))

    print("  // Generated by tool/reference/generate_reference_charts.py")
    print("  const references = <RefChart>[")
    for r in rows:
        (label, place, lat, lon, zone, y, mo, d, h, mi, s, utc, offset, v, asc_rasi, nak,
         pad, lord, bal) = r
        print("    RefChart(")
        print(f"      label: '{label}',")
        print(f"      place: '{place}',")
        print(f"      latitude: {lat},")
        print(f"      longitude: {lon},")
        print(f"      zone: '{zone}',")
        print(f"      local: [{y}, {mo}, {d}, {h}, {mi}, {s}],")
        print(f"      utc: [{utc.year}, {utc.month}, {utc.day}, {utc.hour}, {utc.minute}, {utc.second}],")
        print(f"      offsetMinutes: {offset},")
        print(f"      ascendant: {v['asc']:.6f},")
        print(f"      lagnaRasi: {asc_rasi},")
        print("      longitudes: {")
        for p in ["sun", "moon", "mars", "mercury", "jupiter", "venus", "saturn", "rahu", "ketu"]:
            print(f"        Planet.{p}: {v[p][0]:.6f},")
        print("      },")
        retro = [p for p in ["mars", "mercury", "jupiter", "venus", "saturn"] if v[p][1] < 0]
        print(f"      retrograde: {{{', '.join('Planet.' + p for p in retro)}}},")
        print(f"      moonNakshatra: {nak},")
        print(f"      moonPadam: {pad},")
        print(f"      dasaLord: Planet.{lord},")
        print(f"      dasaBalanceDays: {bal:.3f},")
        print("    ),")
    print("  ];")


if __name__ == "__main__":
    main()
