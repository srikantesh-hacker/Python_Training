def has_pair_sum(scores, target):
    left = 0
    right = len(scores) - 1

    while left < right:
        current_sum = scores[left] + scores[right]
        if current_sum == target:
            return True, (left, right), (scores[left], scores[right])
        elif current_sum < target:
            left += 1
        else:
            right -= 1

    return False, None, None


scores = [10, 20, 30, 40, 50, 60]
found, indices, pair = has_pair_sum(scores, 70)
print("Pair exists:", found)
print("Indices:", indices)
print("Scores:", pair)