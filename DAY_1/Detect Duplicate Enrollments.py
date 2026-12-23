
def find_duplicate_enrollments(enrollments):
    seen = set()
    duplicate_set = set()
    duplicates = []

    for enrollment in enrollments:
        if enrollment in seen:
            if enrollment not in duplicate_set:
                duplicates.append(enrollment)
                duplicate_set.add(enrollment)
        else:
            seen.add(enrollment)

    return duplicates


enrollments = [
    (101, "Python"),
    (102, "Java"),
    (103, "Python"),
    (101, "Python"),
    (104, "SQL"),
    (102, "Java"),
    (105, "Python")
]

print("Duplicate Enrollments:")
print(find_duplicate_enrollments(enrollments))
