
def calculate_attendance_percentage(attendance):
    result = {}

    for learner in attendance:
        name = learner["name"]
        present = learner["present"]
        total = learner["total"]

        if total > 0:
            percentage = (present / total) * 100
        else:
            percentage = 0

        result[name] = percentage

    return result


attendance = [
    {"id": 101, "name": "Amit", "present": 18, "total": 20},
    {"id": 102, "name": "Neha", "present": 15, "total": 20},
    {"id": 103, "name": "Raj", "present": 20, "total": 20},
    {"id": 104, "name": "Priya", "present": 12, "total": 20}
]

print("Attendance Percentages:")
print(calculate_attendance_percentage(attendance))
