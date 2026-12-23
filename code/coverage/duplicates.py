def get_unique_ids(ids):
    if not ids:
        return []

    unique = [ids[0]]
    slow = 0

    for fast in range(1, len(ids)):
        if ids[fast] != ids[slow]:
            slow += 1
            unique.append(ids[fast])

    return unique


ids = [101, 101, 102, 103, 104, 105]
print(get_unique_ids(ids))