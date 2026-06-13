import csv
import random
import os
import sys

NUM_ROWS = 50


COLUMNS = ["YEAR", "RATING", "DIRECTOR", "GENRE"]

def generate_row():
    return {
        "YEAR": random.randint(1990, 2025),
        "RATING": round(random.uniform(1.0, 10.0), 1),
        "DIRECTOR": random.choice(["Nolan","Tarantino","Spielberg","Fincher","Cameron"]),
        "GENRE": random.choice(["comedy", "horror", "action","romantic"]),
    }

OUTPUT_DIR = sys.argv[1] if len(sys.argv) > 1 else "/data"
OUTPUT_FILE = os.path.join(OUTPUT_DIR, "data.csv")

os.makedirs(OUTPUT_DIR, exist_ok=True)

rows = [generate_row() for _ in range(NUM_ROWS)]

with open(OUTPUT_FILE, "w", newline="", encoding="utf-8") as f:
    writer = csv.DictWriter(f, fieldnames=COLUMNS)
    writer.writeheader()
    writer.writerows(rows)

