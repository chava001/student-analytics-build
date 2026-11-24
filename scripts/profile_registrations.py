import csv
from pathlib import Path

project_folder = Path(__file__).resolve().parent.parent
csv_file = project_folder / "data" / "raw" / "oulad" / "studentRegistration.csv"

total_rows = 0
students = set()
registrations = set()

with csv_file.open(encoding="utf-8-sig", newline="") as file:
    for row in csv.DictReader(file):
        total_rows += 1

        student = row["id_student"]
        module = row["code_module"]
        offering = row["code_presentation"]

        students.add(student)
        registrations.add((student, module, offering))

print("Total rows:", total_rows)
print("Distinct students:", len(students))
print("Distinct registrations:", len(registrations))
print("Repeated registration rows:", total_rows - len(registrations))