
attendance = [80, 90, 70, 85, 95, 75, 100]

k = 3

# Check whether enough elements exist
if len(attendance) < k:
    print("Not enough attendance records")

else:
    # Calculate the first window sum
    window_sum = sum(attendance[:k])

    max_sum = window_sum
    max_start = 0

    averages = []

    averages.append(window_sum / k)

    # Move the sliding window
    for i in range(k, len(attendance)):
        window_sum = (
            window_sum
            - attendance[i - k]
            + attendance[i]
        )

        averages.append(window_sum / k)

        if window_sum > max_sum:
            max_sum = window_sum
            max_start = i - k + 1

    print("Average Attendance for Each Group:")

    for i, avg in enumerate(averages):
        print(
            f"Days {i+1}-{i+k}: {avg:.2f}%"
        )

    print("\nMaximum Total Attendance:", max_sum)

    print(
        "Days with Maximum Attendance:",
        max_start + 1,
        "to",
        max_start + k
    )

    print(
        "Maximum Average Attendance:",
        max_sum / k
    )

