def longest_attendance_streak(attendance):
    current_streak = 0
    best_streak = 0

    for day in attendance:
        if day == 1:
            current_streak += 1
            if current_streak > best_streak:
                best_streak = current_streak
        else:
            current_streak = 0

    return best_streak


attendance = [1, 1, 0, 1, 1, 1, 0, 1]
print(longest_attendance_streak(attendance))  # 3