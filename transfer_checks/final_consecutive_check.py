import os
import re
from datetime import datetime, timedelta

BASE_DIR = '/beegfs/datasets/DYNDOWN/MIROC6ssp370'
INNER_DIRS = ["12km", "4km", "1_33km"]
YEARS = range(1979, 2102)

def check_sequential_dates(data_dir):
    pattern = r'.*_(\d{4})-(\d{2})-(\d{2}).*'
    dates = []

    for file in os.listdir(data_dir):
        match = re.search(pattern, file)
        if match:
            year, month, day = match.groups()
            file_date = datetime(int(year), int(month), int(day))
            dates.append(file_date)

    if not dates:
        print(f"  No dated files found in {data_dir}")
        return False

    dates.sort()

    for i in range(1, len(dates)):
        expected_date = dates[i-1] + timedelta(days=1)
        if dates[i] != expected_date:
            print(f"  [MISSING] {expected_date.date()} "
                  f"(between {dates[i-1].date()} and {dates[i].date()})")
            return False

    print(f"  [OK] All dates sequential.")
    return True


for inner in INNER_DIRS:
    inner_path = os.path.join(BASE_DIR, inner)
    print(f"\n{'='*60}")
    print(f"Checking: {inner_path}")

    if not os.path.isdir(inner_path):
        print(f"  Directory does not exist, skipping.")
        continue

    for year in YEARS:
        year_path = os.path.join(inner_path, str(year))

        if os.path.isdir(year_path):
            print(f"  Year {year}: ", end="", flush=True)
            check_sequential_dates(year_path)
        else:
            print(f"  Year {year}: directory not found")
