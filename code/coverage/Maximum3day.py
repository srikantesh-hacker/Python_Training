def max_three_day_attendance(attendance, k=3):
    if k <= 0 or k > len(attendance):
        return None

    window_sum = sum(attendance[:k])
    max_total = window_sum

    for i in range(k, len(attendance)):
        window_sum += attendance[i] - attendance[i - k]
        if window_sum > max_total:
            max_total = window_sum

    return max_total


attendance = [20, 18, 22, 19, 21, 25, 23]
print(max_three_day_attendance(attendance, 3))  # 69 (from [21, 25, 23])